<%@ page contentType="text/html"%>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="org.apache.commons.lang3.StringUtils" %>
<html xmlns="http://www.w3.org/1999/xhtml" lang="${grailsApplication.config.getProperty('siteDefaultLanguage', String, 'en')}">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><g:message code="alert.title" args="[query.resourceName]" /></title>
    <style>
    /* Gallery styling */
    .info-button {
        border: 1pt solid #C44D34;
        text-decoration: none;
        font-size: 14px;
        padding: 10px 15px 10px 15px;
        color: black;
        border-radius: 8px;
    }

    </style>
</head>

<body style="background-color: #f4f4f4;margin: 0;padding: 0;font-family: 'Roboto', sans-serif;font-size: 16px;line-height: 1.5;">
<table style="background-color: #f4f4f4;border-spacing: 0;border-collapse: collapse;">
    <tr>
        <td align="center" style="padding: 20px;font-family: 'Roboto', sans-serif;font-size: 16px;line-height: 1.5;">
            <table border="0" cellpadding="0" cellspacing="0" width="650" style="background-color: #ffffff;font-family: 'Roboto', sans-serif;font-size: 16px;line-height: 1.5;border-spacing: 0;border-collapse: collapse;">
                <g:render template="/email/header" model="[title: query.name]"/>
                <tr>
                    <td style="background-color: #E8E8E8;color: #000;padding: 40px 30px 40px 30px;text-align: center;font-family: 'Roboto', sans-serif;font-size: 22px;line-height: 1.5;">
                        <g:set var="totalRecords" value="${totalRecords}" />
                        <div>
                        <g:message code="${totalRecords == 1 ? 'email.biocacheimages.summary.one' : 'email.biocacheimages.summary.other'}" args="[g.formatNumber(number: totalRecords, format: '###,###')]"/>
                        </div>
                        <br/>
                        <div>
                            <g:if test="${moreInfo?.queryUrlUIUsed}">
                                <a class="btn info-button" href="${moreInfo.queryUrlUIUsed}"><g:message code="email.biocacheimages.viewall"/></a>
                            </g:if>
                        </div>
                    </td>
                </tr>
            <!-- Records Section -->
                <g:each status="i" in="${records.keySet()}" var="dataResourceId">
                    <tr>
                        <td style="padding: 20px;background-color: white;font-family: 'Roboto', sans-serif;font-size: 14px;line-height: 1.5;">
                            <g:set var="occurrences" value="${records[dataResourceId]}" />
                            <g:set var="dataResourceName" value="${occurrences[0]?.dataResourceName?:dataResourceId}" />
                            <g:set var="dataResourcePublicUrl" value="${occurrences[0]?.dataResourceInfo?.alaPublicUrl}" />

                            <g:set var="lastUpdated" value="${occurrences[0]?.dataResourceInfo?.lastUpdated}" />
                            <table style="width: 100%">
                                <tr>
                                    <td colspan="4">
                                        <h3><g:message code="email.label.dataset"/> <a href="${dataResourcePublicUrl}" style="color: #003A70;text-decoration: none;">${dataResourceName}</a></h3>
                                        <hr/>
                                    </td>
                                </tr>
                                <g:each in="${occurrences}" var="oc" status="j">
                                    <g:if test="${j % 4 == 0}">
                                        <tr>
                                    </g:if>
                                    <td style="width: 25%; vertical-align: top;">
                                        <a href="${query.baseUrlForUI}/occurrences/${oc.uuid}" style="color: #003A70;font-family: 'Roboto', sans-serif;font-size: 16px;line-height: 1.5;">
                                            <img src="${oc.smallImageUrl}" alt="${message(code:"biocache.images.alt.image", args:[oc.scientificName])}" style="vertical-align: top; width:150px; height:150px;border-radius: 6px;line-height: 100%;"/></a>
                                        <br/>
                                        <i>${oc.scientificName}</i><br>
                                    </td>
                                    <g:if test="${(j + 1) % 4 == 0 || j + 1 == occurrences.size()}">
                                        </tr>
                                    </g:if>
                                </g:each>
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

