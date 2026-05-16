require 'rails_helper'

RSpec.describe NominatimService do

  describe '.parse_xml' do
    it 'extrae latitud y longitud correctamente' do
      xml = <<~XML
        <?xml version="1.0"?>
        <searchresults>
          <place lat="7.1169842" lon="-73.1047294"
                 display_name="Bucaramanga, Santander, Colombia"/>
        </searchresults>
      XML

      result = NominatimService.parse_xml(xml)

      expect(result[:lat]).to eq('7.1169842')
      expect(result[:lon]).to eq('-73.1047294')
      expect(result[:display_name]).to include('Bucaramanga')
    end

    it 'retorna nil si no hay resultados' do
      xml = '<searchresults></searchresults>'
      expect(NominatimService.parse_xml(xml)).to be_nil
    end

    it 'retorna nil si el XML esta vacio' do
      expect(NominatimService.parse_xml('')).to be_nil
    end
  end
end