require 'net/http'
require 'rexml/document'

class NominatimService 
  BASE_URL = "https://nominatim.openstreetmap.org/search"

  def self.search(city)
    uri = URI(BASE_URL)
    uri.query = URI.encode_www_form(q: city, format: 'xml', limit: 1)

    http = Net::HTTP.new(uri.host, uri.port)
    http.use_ssl = true

    request = Net::HTTP::Get.new(uri)
    request['User-Agent'] = 'SymplificaApp/1.0'

    response = http.request(request)
    parse_xml(response.body)
  end
  
  def self.parse_xml(xml_body)
    doc = REXML::Document.new(xml_body)
    place = doc.elements['searchresults/place']

    return nil unless place

    {
      lat: place.attributes['lat'],
      lon: place.attributes['lon'],
      display_name: place.attributes['display_name']
    }
  end
end