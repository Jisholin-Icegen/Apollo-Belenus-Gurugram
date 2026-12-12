using System;
using System.Collections.Concurrent;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Security.Cryptography;
using System.Text;
using System.Web;

public static class Tenant
{
    public class HospitalInfo
    {
        public string Code { get; set; }
        public string Conn { get; set; }
        public string DisplayName { get; set; }
        public string Subtitle { get; set; }
        public string LogoPath { get; set; }
        public string Address { get; set; }
        public DateTime Exp { get; set; }
    }

    static readonly ConcurrentDictionary<string, HospitalInfo> Cache =
        new ConcurrentDictionary<string, HospitalInfo>(StringComparer.OrdinalIgnoreCase);

    static string ReadText(IDataRecord reader, string column)
    {
        try
        {
            int i = reader.GetOrdinal(column);
            if (reader.IsDBNull(i)) return "";
            string v = Convert.ToString(reader.GetValue(i));
            return v == null ? "" : v.Trim();
        }
        catch (IndexOutOfRangeException)
        {
            return "";
        }
    }

    public static HospitalInfo GetHospitalInfo(string code)
    {
        if (string.IsNullOrWhiteSpace(code)) return null;
        code = code.Trim();

        HospitalInfo cached;
        Cache.TryGetValue(code, out cached);
        if (cached != null && cached.Exp > DateTime.UtcNow) return cached;

        try
        {
            using (var con = new SqlConnection(ConfigurationManager.ConnectionStrings["CentralDB"].ConnectionString))
            using (var cmd = new SqlCommand("dbo.SP_GET_HOSPITAL_CONNECTION", con) { CommandType = CommandType.StoredProcedure })
            {
                cmd.Parameters.AddWithValue("@HospitalCode", code);
                con.Open();

                using (var reader = cmd.ExecuteReader(CommandBehavior.SingleRow))
                {
                    if (!reader.Read())
                    {
                        HospitalInfo removed;
                        Cache.TryRemove(code, out removed);
                        return null;
                    }

                    string connStr = ReadText(reader, "ConnectionString");
                    if (connStr.Length == 0) return cached;

                    var info = new HospitalInfo
                    {
                        Code = code,
                        Conn = connStr,
                        DisplayName = ReadText(reader, "DisplayName"),
                        Subtitle = ReadText(reader, "Subtitle"),
                        LogoPath = ReadText(reader, "LogoPath"),
                        Address = ReadText(reader, "Address"),
                        Exp = DateTime.UtcNow.AddMinutes(5)
                    };
                    Cache[code] = info;
                    return info;
                }
            }
        }
        catch (SqlException)
        {
            return cached;
        }
    }

    public static string GetConnectionString(string code)
    {
        var info = GetHospitalInfo(code);
        return info != null ? info.Conn : null;
    }

    public static string CurrentCode
    {
        get
        {
            var ctx = HttpContext.Current;
            if (ctx == null) return null;

            var c = ctx.Items["HOSPITAL"] as string;
            if (!string.IsNullOrEmpty(c)) return c;

            return (ctx.Session != null) ? ctx.Session["HOSPITAL"] as string : null;
        }
    }

    public static HospitalInfo CurrentInfo
    {
        get
        {
            var code = CurrentCode;
            if (string.IsNullOrEmpty(code)) return null;
            return GetHospitalInfo(code);
        }
    }

    public static string ConnectionString
    {
        get
        {
            var info = CurrentInfo;
            if (info != null && !string.IsNullOrEmpty(info.Conn)) return info.Conn;
            return ConfigurationManager.ConnectionStrings["cineConn"].ConnectionString;
        }
    }

    public static string ResolveImageUrl(string logoPath)
    {
        if (string.IsNullOrWhiteSpace(logoPath)) return "";

        string trimmed = logoPath.Trim();
        if (trimmed.StartsWith("http://", StringComparison.OrdinalIgnoreCase) ||
            trimmed.StartsWith("https://", StringComparison.OrdinalIgnoreCase))
        {
            return trimmed;
        }

        trimmed = trimmed.Replace('\\', '/').TrimStart('~', '/');
        if (trimmed.Length == 0 || trimmed.IndexOf("..", StringComparison.Ordinal) >= 0) return "";
        return VirtualPathUtility.ToAbsolute("~/" + trimmed);
    }

    public static SqlConnection Open()
    {
        var con = new SqlConnection(ConnectionString);
        con.Open();
        return con;
    }

    public static void ResolveFromRequest(HttpRequest req)
    {
        string enc = req.Headers["X-Hospital"];
        if (string.IsNullOrEmpty(enc)) enc = req["HOSPITAL"];
        if (string.IsNullOrEmpty(enc)) return;

        try
        {
            string code = Decrypt(enc);
            if (GetHospitalInfo(code) != null)
            {
                HttpContext.Current.Items["HOSPITAL"] = code;
                if (HttpContext.Current.Session != null)
                {
                    HttpContext.Current.Session["HOSPITAL"] = code;
                }
            }
        }
        catch (FormatException) { }
        catch (CryptographicException) { }
    }

    public static string Decrypt(string b64)
    {
        byte[] data = Convert.FromBase64String(b64.Replace(' ', '+'));
        using (var aes = Aes.Create())
        {
            aes.Key = Encoding.UTF8.GetBytes(ConfigurationManager.AppSettings["CryptoKey"]);
            aes.IV = Encoding.UTF8.GetBytes(ConfigurationManager.AppSettings["CryptoIV"]);
            aes.Mode = CipherMode.CBC;
            aes.Padding = PaddingMode.PKCS7;
            using (var dec = aes.CreateDecryptor())
                return Encoding.UTF8.GetString(dec.TransformFinalBlock(data, 0, data.Length));
        }
    }
}