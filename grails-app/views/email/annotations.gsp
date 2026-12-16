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
<table style="border: 0; width: 100%; background-color: #f4f4f4;border-spacing: 0;border-collapse: collapse;">
    <tr>
        <td align="center" style="padding: 20px;font-family: 'Roboto', sans-serif;font-size: 16px;line-height: 1.5;">
            <table border="0" cellpadding="0" cellspacing="0" width="650" style="background-color: #ffffff;font-family: 'Roboto', sans-serif;font-size: 16px;line-height: 1.5;border-spacing: 0;border-collapse: collapse;">
                <g:render template="/email/header" model="[title: query.name]"/>
                <tr>
                    <td style="background-color: #E8E8E8;color: #000;padding: 40px 30px 40px 30px;text-align: center;font-family: 'Roboto', sans-serif;font-size: 22px;line-height: 1.5;">
                        <div><g:message code="${totalRecords == 1 ? 'email.annotations.summary.one' : 'email.annotations.summary.other'}" args="[totalRecords as String]"/>
                        </div>
                        <div style="padding-top: 20px;">
                            <g:if test="${moreInfo?.queryUrlUIUsed}">
                                <a class="btn info-button" href="${moreInfo.queryUrlUIUsed}"><g:message code="email.annotations.viewall"/></a>
                            </g:if>
                        </div>
                    </td>
                </tr>
            <!-- Records Section -->
                <g:each status="i" in="${records}" var="oc">
                    <tr>
                        <td style="padding: 20px;background-color: white;font-family: 'Roboto', sans-serif;font-size: 14px;line-height: 1.5;">
                        <g:set var="occurrencelink" value="${query.baseUrlForUI}/occurrences/${oc.uuid}"></g:set>
                        <g:set var="assertionlink" value="${query.baseUrl}/occurrences/${oc.uuid}/assertions"></g:set>
                        <table style="width: 100%">
                            <tr style="vertical-align: top;">
                                <td style="width: 37%">
                                     <table>
                                        <tr>
                                            <td style="white-space: nowrap; vertical-align: top; text-align: right; padding-right: 10px;">
                                            <strong>${i+1}. </strong>
                                            </td>
                                             <td style="vertical-align: top;">
                                                 <a href="${occurrencelink}" style="color: #003A70;text-decoration: none;font-family: 'Roboto', sans-serif;font-size: 16px;line-height: 1.5;">
                                                    <strong><em>${oc.scientificName?: oc.vernacularName ?: oc.raw_raw_scientificName }</em></strong>
                                                 </a>
                                                 <p>
                                                    <g:if test="${oc.vernacularName}">
                                                         ${oc.vernacularName}<br/>
                                                    </g:if>
                                                     <g:if test="${oc.stateProvince}">
                                                         ${oc.stateProvince}<br/>
                                                     </g:if>
                                                     <g:if test="${oc.family}">
                                                         <g:message code="email.label.family"/> ${oc.family}<br/>
                                                     </g:if>
                                                     <g:if test="${oc.dataProviderName}">
                                                         <g:message code="email.label.source"/> ${oc.dataProviderName}
                                                     </g:if>
                                                 </p>
                                             </td>
                                        </tr>
                                     </table>
                                </td>
                                <td class="annotation" nowrap="nowrap" style="width: 30%; padding-left:10px;padding-top:8px; word-wrap: break-word; white-space: normal;">
                                    <g:if test="${oc.user_assertions?.size() > 0}">
                                        <%
                                            def latestAssertion = oc.user_assertions[0] // Get the first (latest) assertion
                                        %>
                                        <b><g:message code="email.label.comment"/></b><br/>
                                        <i>${StringUtils.abbreviate(latestAssertion.comment, 100)}</i>
                                        <br>-<b>${latestAssertion.userDisplayName}<g:if test="${latestAssertion.created}">,&nbsp;
                                                    <%
                                                        try {
                                                            def parsedDate = Date.parse("yyyy-MM-dd'T'HH:mm:ss'Z'", latestAssertion.created)
                                                            out << parsedDate.format('dd MMM yyyy')
                                                        } catch (Exception e) {
                                                            out << latestAssertion.created
                                                        }
                                                    %>
                                             </g:if>
                                          </b>
                                     </g:if>
                                </td>
                                <td style="width: 33%; text-align: right;" >
                                    <g:if test="${oc.image != null}">
                                        <a href="${query.baseUrlForUI}/occurrences/${oc.uuid}">
                                            <img src="${oc.smallImageUrl}" alt="${message(code:'biocache.alt.image.for.record')}" style="vertical-align: top;max-width: 150px; width: 150px; height: 150px;border-radius: 6px;line-height: 100%;"/>
                                        </a>
                                    </g:if>
                                    <g:elseif test="${oc.image}">
                                        <a href="${query.baseUrlForUI}/occurrences/${oc.uuid}">
                                            <img src="${oc.image}" alt="${message(code:"biocache.alt.image.for.record")}" style="vertical-align: top;max-width: 150px; width: 150px; height: 150px;border-radius: 6px;line-height: 100%;"/>
                                        </a>
                                    </g:elseif>
                                    <g:else>
                                        <img src="${grailsApplication.config.grails.serverURL}/assets/email/no-image-available.png" alt="${message(code:'email.image.none')}" style="vertical-align: top;max-width: 150px; width: 150px;height: 150px;border-radius: 6px;line-height: 100%;" />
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
