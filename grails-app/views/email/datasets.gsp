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
                        <div> <g:set var="shownCount" value="${totalRecords ?: (records?.size() ?: 0)}"/><g:message code="${shownCount == 1 ? 'email.datasets.summary.one' : 'email.datasets.summary.other'}" args="[shownCount as String]"/>
                        </div>
                    </td>
                </tr>
            <!-- Records Section -->
                <g:each status="i" in="${records}" var="oc">
                    <tr>
                        <td style="padding: 20px;background-color: white;font-family: 'Roboto', sans-serif;font-size: 14px;line-height: 1.5;">
                            <g:set var="oclink" value="${oc.details?.alaPublicUrl}"></g:set>
                            <table style="width: 100%">
                                <tr style="vertical-align: top;">
                                    <td style="width: 70%">
                                        <table>
                                            <tr>
                                                <td style="white-space: nowrap; vertical-align: top; text-align: right; padding-right: 10px;">
                                                    <strong>${i+1}. </strong>
                                                </td>
                                                <td style="vertical-align: top;">
                                                    <a href="${oclink}" style="color: #003A70;font-family: 'Roboto', sans-serif;font-size: 16px;line-height: 1.5;">
                                                        <strong><em>${oc.name}</em></strong>
                                                    </a>
                                                    <p>
                                                        <g:if test="${oc.details?.licenseType}">
                                                            <g:message code="email.label.licence"/> ${oc.details?.licenseType}<br/>
                                                        </g:if>
                                                        <g:if test="${oc.details?.resourceType}">
                                                            <g:message code="email.label.contenttype"/> ${oc.details?.resourceType}<br/>
                                                        </g:if>
                                                        <g:if test="${oc.details?.pubShortDescription}">
                                                            ${StringUtils.abbreviate(oc.details?.pubShortDescription, 200)}
                                                            <br/>
                                                        </g:if>
                                                        <g:else>
                                                            <g:if test="${oc.details?.pubDescription}">
                                                                ${StringUtils.abbreviate(oc.details?.pubDescription, 200)}
                                                                <br/>
                                                            </g:if>
                                                        </g:else>
                                                    </p>
                                                </td>
                                            </tr>
                                        </table>
                                    </td>
                                    <td style="width: 33%; text-align: right;" >
                                        <g:if test="${oc.image != null}">
                                            <a href="${query.baseUrlForUI}/occurrences/${oc.uuid}">
                                                <img src="${oc.smallImageUrl}" alt="${message(code:'biocache.alt.image.for.record')}" style="vertical-align: top;max-width: 150px; width: 150px; height: 150px;border-radius: 6px;line-height: 100%;"/>
                                            </a>
                                        </g:if>

                                        <g:if test="${oc.details?.lastUpdated}">
                                            <%
                                                SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss'Z'")
                                                dateFormat.setTimeZone(TimeZone.getTimeZone("UTC"))
                                                Date updatedDate = dateFormat.parse(oc.details?.lastUpdated)
                                            %>
                                            <g:message code="email.label.updated"/> ${new SimpleDateFormat("dd MMM yyyy").format(updatedDate)}<br/>
                                        </g:if>
                                        <g:else>
                                            <g:if test="${oc.details?.dateCreated}">
                                                <%
                                                    Date createdDate = dateFormat.parse(oc.details?.dateCreated)
                                                %>
                                                <g:message code="email.label.created"/> ${new SimpleDateFormat("dd MMM yyyy").format(createdDate)}<br/>
                                            </g:if>
                                        </g:else>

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
