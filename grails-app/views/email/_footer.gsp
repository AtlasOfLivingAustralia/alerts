<%--
  Shared email footer. Every part comes from the email.branding.* config (see application.yml);
  the defaults are the ALA ones. An empty value hides its part.
--%>
<g:set var="serverURL" value="${grailsApplication.config.getProperty('grails.serverURL', String, '')}"/>
<g:set var="footerColor" value="${grailsApplication.config.getProperty('email.branding.footerColor', String, '#C44D34')}"/>
<g:set var="acknowledgement" value="${grailsApplication.config.getProperty('email.branding.acknowledgement', String, '')}"/>
<g:set var="footerText" value="${grailsApplication.config.getProperty('email.branding.footerText', String, '')}"/>
<g:set var="showFooterLogos" value="${grailsApplication.config.getProperty('email.branding.footerLogos', Boolean, true)}"/>
<g:set var="mailingAddress" value="${grailsApplication.config.getProperty('email.branding.mailingAddress', String, '')}"/>
<g:set var="contactEmail" value="${grailsApplication.config.getProperty('email.branding.contactEmail', String, '')}"/>
<g:set var="orgNameShort" value="${grailsApplication.config.getProperty('skin.orgNameShort', String, 'ALA')}"/>
<!-- Footer Section -->
<g:if test="${acknowledgement || footerText}">
<tr>
    <td style="padding: 35px 70px 35px 70px;background-color: ${footerColor};color: #fff;font-family: 'Roboto', sans-serif;font-size: 14px;line-height: 1.43;text-align: center;">
        <g:if test="${acknowledgement}">${raw(acknowledgement)}</g:if>
        <g:if test="${footerText}">${raw(footerText)}</g:if>
    </td>
</tr>
</g:if>
<tr>
    <td style="padding: 35px 70px 5px 70px;background-color: #ffffff;color: #000;font-family: 'Roboto', sans-serif;font-size: 14px;line-height: 1.43;text-align: center;">
        <g:if test="${showFooterLogos}">
        <p>
            <a href="https://www.education.gov.au/national-collaborative-research-infrastructure-strategy-ncris"><img loading="lazy"  src="${serverURL}/assets/email/NCRIS_150px-150x109.jpg" alt="NCRIS logo" width="125" height="90"></a>&nbsp;
        &nbsp;<a href="https://csiro.au/"><img loading="lazy" src="${serverURL}/assets/email/CSIRO_Solid_RGB-150x150.png" alt="CSIRO logo" width="90" height="90"></a>&nbsp;
        &nbsp;<a href="https://www.gbif.org/en/"><img loading="lazy"  src="${serverURL}/assets/email/GBIF_109px.png" alt="GBIF logo" width="171" height="90"></a>
        </p>
        </g:if>
        <div style="margin-top: 25px;">
            <g:if test="${mailingAddress}">
            <div>
                <p><g:message code="email.footer.mailingaddress" default="Our mailing address is:"/> </p>
                ${raw(mailingAddress)}
            </div>
            <br/>
            </g:if>
            <g:if test="${contactEmail}">
            <g:message code="email.footer.contact" default="Contact:"/> <a href="mailto:${contactEmail}">${contactEmail}</a>
            <br/>
            </g:if>
            <g:message code="email.footer.optin" args="[orgNameShort]" default="You are receiving this email because you opted in to ${orgNameShort} alerts."/>
            <br/>
        </div>
    </td>
</tr>
