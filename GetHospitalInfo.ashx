<%@ WebHandler Language="C#" Class="GetHospitalInfo" %>

using System;
using System.Web;
using System.Web.Script.Serialization;
using System.Web.SessionState;

public class GetHospitalInfo : IHttpHandler, IRequiresSessionState
{
    public void ProcessRequest(HttpContext context)
    {
        context.Response.ContentType = "application/json; charset=utf-8";
        context.Response.Cache.SetCacheability(HttpCacheability.NoCache);
        context.Response.Cache.SetNoStore();

        Tenant.HospitalInfo info = null;
        try
        {
            Tenant.ResolveFromRequest(context.Request);
            info = Tenant.CurrentInfo;
        }
        catch (Exception)
        {
            info = null;
        }

        var payload = new
        {
            code = info != null ? info.Code : "",
            name = info != null ? info.DisplayName : "",
            subtitle = info != null ? info.Subtitle : "",
            address = info != null ? info.Address : "",
            logoUrl = info != null ? Tenant.ResolveImageUrl(info.LogoPath) : ""
        };

        context.Response.Write(new JavaScriptSerializer().Serialize(payload));
    }

    public bool IsReusable { get { return false; } }
}
