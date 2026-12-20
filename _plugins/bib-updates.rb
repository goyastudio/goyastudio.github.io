# Exposes papers with an `update_date` field in the bibliography as
# site.data['bib_updates'], so the About page's latest updates read the same
# entries as the publications page instead of a separately maintained list.
require 'bibtex'

module Jekyll
  class BibUpdatesGenerator < Generator
    safe true
    priority :high

    def generate(site)
      scholar = site.config['scholar'] || {}
      source = (scholar['source'] || '/_bibliography/').sub(%r{\A/}, '')
      path = File.join(site.source, source, scholar['bibliography'] || 'papers.bib')
      return unless File.exist?(path)

      bib = BibTeX.open(path, filter: nil)
      site.data['bib_updates'] = bib.data.filter_map do |entry|
        next unless entry.respond_to?(:fields) && entry.field?(:update_date)

        {
          'title' => entry[:title].to_s.delete('{}'),
          'date' => entry[:update_date].to_s,
          'url' => "/publications/##{entry.key}",
        }
      end
    end
  end
end
