package au.org.ala.alerts

import grails.testing.web.GrailsWebUnitTest
import spock.lang.Specification
import spock.lang.Unroll

/**
 * The alert emails take their branding (logo, header, footer) from the email.branding.* config
 * and their text from i18n, so a portal other than the ALA can send them without ALA branding.
 */
class EmailBrandingSpec extends Specification implements GrailsWebUnitTest {

    static final List<String> ALA_MARKS = ['Traditional Owners', 'GPO Box 1700', 'ala.org.au', 'ALA Alerts', 'NCRIS', 'CSIRO']

    Map baseModel() {
        [query           : [name: 'Capas espaciales', resourceName: 'Portal', baseUrlForUI: 'https://example.org', baseUrl: 'https://example.org/ws'],
         title           : 'Capas espaciales',
         moreInfo        : [queryUrlUIUsed: 'https://example.org/more'],
         records         : [],
         totalRecords    : 3,
         unsubscribeOne  : 'https://example.org/unsubscribe',
         stopNotification: 'https://example.org/notification/myAlerts']
    }

    /** Unit tests load neither application.yml nor messages.properties: start every test from the ALA defaults. */
    def setup() {
        Properties messages = new Properties()
        new File('grails-app/i18n/messages.properties').withReader('UTF-8') { messages.load(it) }
        messages.each { k, v ->
            messageSource.addMessage(k as String, Locale.default, v as String)
            messageSource.addMessage(k as String, Locale.ENGLISH, v as String)
        }
        config.merge([
                'skin.orgNameShort'               : 'ALA',
                'email.branding.homeUrl'          : 'https://www.ala.org.au',
                'email.branding.logoUrl'          : '',
                'email.branding.bannerUrl'        : '',
                'email.branding.headerColor'      : '#003A70',
                'email.branding.headerAccentColor': '',
                'email.branding.footerColor'      : '#C44D34',
                'email.branding.acknowledgement'  : '',
                'email.branding.footerText'       : '',
                'email.branding.footerLogos'      : true,
                'email.branding.mailingAddress'   : '',
                'email.branding.contactEmail'     : ''])
    }

    void setPortalBranding() {
        config.merge([
                'skin.orgNameShort'               : 'GBIF.ES',
                'email.branding.homeUrl'          : 'https://www.gbif.es',
                'email.branding.logoUrl'          : 'https://www.gbif.es/logo.jpg',
                'email.branding.bannerUrl'        : 'none',
                'email.branding.headerColor'      : '#212121',
                'email.branding.headerAccentColor': '#f26649',
                'email.branding.footerColor'      : '#212121',
                'email.branding.acknowledgement'  : '',
                'email.branding.footerText'       : '<p>GBIF-ES es el Nodo Nacional de Información en Biodiversidad.</p>',
                'email.branding.footerLogos'      : false,
                'email.branding.mailingAddress'   : '',
                'email.branding.contactEmail'     : 'info@gbif.es'])
    }

    void setAlaBranding() {
        config.merge([
                'skin.orgNameShort'             : 'ALA',
                'email.branding.acknowledgement': '<p>The Atlas of Living Australia acknowledges Australia\'s Traditional Owners</p>',
                'email.branding.mailingAddress' : 'Atlas of Living Australia, GPO Box 1700<br> Canberra ACT 2601 Australia'])
    }

    @Unroll
    def "the #template email carries no ALA branding when a portal sets its own"() {
        given:
        setPortalBranding()

        when:
        String html = render(view: "/email/${template}", model: baseModel() + (template == 'biocacheImages' ? [records: [:]] : [:]))

        then:
        ALA_MARKS.every { !html.contains(it) }
        html.contains('https://www.gbif.es/logo.jpg')
        html.contains('href="https://www.gbif.es"')
        html.contains('GBIF.ES Alerts - Capas espaciales')
        html.contains('border-bottom: 4px solid #f26649')
        !html.contains('banner-ocean.png')
        html.contains('Nodo Nacional de Información en Biodiversidad')
        html.contains('mailto:info@gbif.es')
        html.contains('opted in to GBIF.ES alerts')

        where:
        template << ['biocache', 'biocacheImages', 'annotations', 'myAnnotations', 'datasets', 'dataresource', 'specieslist', 'layers']
    }

    def "the blogs email takes the portal name, banner and footer from the config"() {
        given:
        setPortalBranding()
        config.merge(['ala.baseURL': 'https://www.gbif.es', 'siteDefaultLanguage': 'es'])

        when:
        String html = render(view: '/email/blogs', model: baseModel() + [records: []])

        then:
        ALA_MARKS.every { !html.contains(it) }
        html.contains('Latest GBIF.ES Blog Updates')
        html.contains('All GBIF.ES news &amp; updates')
        !html.contains('banner-ocean.png')
        html.contains("Don't want to receive these emails? You can <a href=\"https://example.org/unsubscribe\">unsubscribe</a>.")
        html.contains('lang="es"')
    }

    def "with the ALA config the layers email keeps the ALA header and footer"() {
        given:
        setAlaBranding()

        when:
        String html = render(view: '/email/layers', model: baseModel())

        then:
        html.contains('ALA Alerts - Capas espaciales')
        html.contains('href="https://www.ala.org.au"')
        html.contains('/assets/email/logo-dark.png')
        html.contains('banner-ocean.png')
        html.contains('Traditional Owners')
        html.contains('GPO Box 1700')
        html.contains('NCRIS logo')
        html.contains('3 spatial layers have been updated')
    }

    def "a summary count is printed as it is, not formatted by the locale"() {
        given:
        setPortalBranding()

        when:
        String html = render(view: '/email/datasets', model: baseModel() + [totalRecords: 1234])

        then:
        html.contains('1234 datasets have been updated')
    }

    def "a list email with no total counts the records it lists"() {
        given:
        setPortalBranding()
        Map model = baseModel() + [records: [[displayname: 'A'], [displayname: 'B']], totalRecords: 0]

        when:
        String html = render(view: '/email/layers', model: model)

        then:
        html.contains('2 spatial layers have been updated')
    }

    def "the layers email labels come from i18n"() {
        given:
        setPortalBranding()
        Map model = baseModel() + [records: [[displayname: 'Riqueza', keywords: 'riqueza', source: 'MITECO',
                                              minlatitude: 27.63169, maxlatitude: 43.79975, minlongitude: -18.26365, maxlongitude: 4.40603,
                                              description: 'Número de especies', type: 'Contextual', classification1: 'Nacional']],
                                   totalRecords: 1]

        when:
        String html = render(view: '/email/layers', model: model)

        then:
        html.contains('1 spatial layer has been updated')
        !html.contains('email.')
        html.contains('Keywords: riqueza')
        html.contains('Source: MITECO')
        html.contains('Extents: Latitude 27.63169 to 43.79975, Longitude -18.26365 to 4.40603')
        html.contains('Layer type: Contextual')
    }
}
