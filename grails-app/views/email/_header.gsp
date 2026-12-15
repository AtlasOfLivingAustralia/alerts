<%@ page import="java.text.SimpleDateFormat" %>
<%--
  Shared email header: logo and banner. Branding comes from the email.branding.* config
  (see application.yml); the defaults are the ALA ones. Model: title (the alert name).
--%>
<g:set var="serverURL" value="${grailsApplication.config.getProperty('grails.serverURL', String, '')}"/>
<g:set var="homeUrl" value="${grailsApplication.config.getProperty('email.branding.homeUrl', String, 'https://www.ala.org.au')}"/>
<g:set var="logoUrl" value="${grailsApplication.config.getProperty('email.branding.logoUrl', String, '') ?: serverURL + '/assets/email/logo-dark.png'}"/>
<g:set var="bannerUrl" value="${grailsApplication.config.getProperty('email.branding.bannerUrl', String, '') ?: serverURL + '/assets/email/banner-ocean.png'}"/>
<g:set var="showBanner" value="${bannerUrl != 'none'}"/>
<g:set var="headerColor" value="${grailsApplication.config.getProperty('email.branding.headerColor', String, '#003A70')}"/>
<g:set var="headerAccentColor" value="${grailsApplication.config.getProperty('email.branding.headerAccentColor', String, '')}"/>
<g:set var="orgNameShort" value="${grailsApplication.config.getProperty('skin.orgNameShort', String, 'ALA')}"/>
<!-- Logo -->
<tr>
    <td style="text-align: center; padding: 20px; background-color: #fff;">
        <a href="${homeUrl}" target="_blank" >
            <img src="${logoUrl}" height="60" alt="${orgNameShort}" style="display: block; margin: auto;border: 0;line-height: 100%;">
        </a>
    </td>
</tr>
<!-- Header -->
<tr>
    <td align="center"<g:if test="${showBanner}"> background="${bannerUrl}"</g:if> width="620" height="120" style="color:white;background-color:${headerColor};<g:if test="${headerAccentColor}">border-bottom: 4px solid ${headerAccentColor};</g:if>padding: 20px 10px 20px 10px;text-align: center;font-family: 'Roboto', sans-serif;font-size: 16px;line-height: 1.5;<g:if test="${showBanner}">background-image:url(${bannerUrl});background-position: top center;background-size: cover;background-repeat: no-repeat</g:if>">
        <h1 style="font-size: 24px; color: #fff;"><g:message code="email.header.title" args="[orgNameShort, title]" default="${orgNameShort} Alerts - ${title}"/></h1>
        <p style="font-size: 16px; color: #fff;"><strong>${new SimpleDateFormat("dd MMM yyyy").format(new Date())}</strong></p>
    </td>
</tr>
