<%@ page contentType="text/html"%>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="org.apache.commons.lang3.StringUtils" %>
<html xmlns="http://www.w3.org/1999/xhtml" lang="${grailsApplication.config.getProperty('siteDefaultLanguage', String, 'en')}">
<head>
  <meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  <meta http-equiv="X-UA-Compatible" content="IE=edge">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title><g:message code="alert.title" args="[query.resourceName]" /></title>
</head>
<style>
  a {
    color: #003A70;
    text-decoration: none;
  }
</style>
<body style="background-color: #f4f4f4;margin: 0;padding: 0;font-family: 'Roboto', sans-serif;font-size: 16px;line-height: 1.5;">
<table border="0" cellpadding="0" cellspacing="0" width="100%" style="background-color: #f4f4f4;border-spacing: 0;border-collapse: collapse;">
  <tr>
    <td align="center" style="padding: 20px;font-family: 'Roboto', sans-serif;font-size: 16px;line-height: 1.5;">
      <table border="0" cellpadding="0" cellspacing="0" width="650" style="background-color: #ffffff;font-family: 'Roboto', sans-serif;font-size: 16px;line-height: 1.5;border-spacing: 0;border-collapse: collapse;">
        <g:render template="/email/header" model="[title: query.name]"/>
        <tr>
          <td style="background-color: #E8E8E8;color: #000;padding: 40px 30px 40px 30px;text-align: center;font-family: 'Roboto', sans-serif;font-size: 22px;line-height: 1.5;">
            <div> <g:set var="shownCount" value="${totalRecords ?: (records?.size() ?: 0)}"/><g:message code="${shownCount == 1 ? 'email.layers.summary.one' : 'email.layers.summary.other'}" args="[shownCount as String]"/>
            </div>
          </td>
        </tr>
      <!-- Records Section -->
        <g:each status="i" in="${records}" var="oc">
          <tr>
            <td style="padding: 20px;background-color: white;font-family: 'Roboto', sans-serif;font-size: 14px;line-height: 1.5;">
              <g:set var="oclink" value="${oc.source_link}"></g:set>
              <table style="width: 100%">
                <tr style="vertical-align: top;">
                  <td style="width: 70%">
                    <a href="${oclink}" style="color: #003A70;text-decoration: none;font-family: 'Roboto', sans-serif;font-size: 16px;line-height: 1.5;">
                      <strong>${i+1}. <strong>${oc.displayname}</strong></strong>
                    </a>
                    <p style="padding-left: 15px;">
                      <g:if test="${oc.keywords}">
                        <g:message code="email.label.keywords"/> ${oc.keywords}<br/>
                      </g:if>
                      <g:if test="${oc.source}">
                        <g:message code="email.label.source"/> ${oc.source}<br/>
                      </g:if>
                      <g:if test="${oc.minlatitude != null && oc.minlongitude != null && oc.maxlatitude != null && oc.maxlongitude != null}">
                        <g:message code="email.layers.extents" args="[oc.minlatitude as String, oc.maxlatitude as String, oc.minlongitude as String, oc.maxlongitude as String]"/><br/>
                      </g:if>
                      <g:if test="${oc.licence_notes}">
                        <g:message code="email.label.licence"/> <a href="${oc.licence_link}" style="color: #003A70;text-decoration: none;font-family: 'Roboto', sans-serif;font-size: 16px;line-height: 1.5;">${oc.licence_notes}</a><br/>
                      </g:if>
                      <br/>
                      <g:if test="${oc.description}">
                        <g:message code="email.label.description"/> ${oc.description}<br/>
                      </g:if>
                    </p>

                  </td>
                  <td style="width: 33%; text-align: left; padding-left: 30px;" >
                    <g:if test="${oc.dt_added}">
                      <g:message code="email.label.dateadded"/> ${new SimpleDateFormat("dd MMM yyyy").format(oc.dt_added)}<br/>
                    </g:if>
                    <g:if test="${oc.type}">
                      <g:message code="email.label.layertype"/> ${oc.type}<br/>
                    </g:if>
                    <g:if test="${oc.classification1}">
                      <g:message code="email.label.classification"/> ${oc.classification1}<br/>
                    </g:if>
                  </td>
                </tr>
              </table>
            </td>
          </tr>
        </g:each>
        <g:render template="/email/footer"/>
        <g:render template="/email/unsubscribe" model="[unsubscribeOne: unsubscribeOne, queryName: query.name]"/>
      </table>
    </td>
  </tr>
</table>
</body>
</html>
