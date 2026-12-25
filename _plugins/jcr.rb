# JCR ranking for journal papers, read from _data/jcr.yml (built by
# scripts/build_jcr_data.py).
#
# JCR year Y is released around June of Y+1. A paper can be counted with any
# edition from the one current when it was first published (online date if
# given, otherwise the issue year) up to the latest, and the best of those is
# shown: lowest JCR top %, then highest IF. Papers older than the earliest
# edition in the data use what is available.
#
# Stars follow the best-category JIF percentile:
#   ★★★★ top 5%, ★★★ top 5-10%, ★★ top 10-25%, ★ top 25-50%.
require 'bibtex'

module Jekyll
  module JcrRanking
    STAR_LEVELS = [[5.0, 4], [10.0, 3], [25.0, 2], [50.0, 1]].freeze

    def self.stars_for(top)
      STAR_LEVELS.each { |limit, stars| return stars if top <= limit }
      0
    end

    # The JCR edition in use on a date: JCR Y comes out around June of Y+1.
    def self.current_edition(online_date, year)
      if online_date.to_s =~ /\A(\d{4})-(\d{1,2})/
        y = Regexp.last_match(1).to_i
        Regexp.last_match(2).to_i >= 7 ? y - 1 : y - 2
      else
        year.to_i - 1
      end
    end

    def self.lookup(site, journal, year, online_date = nil)
      data = site.data['jcr']
      return nil unless data && journal

      editions = data['journals'][journal.to_s.delete('{}').strip]
      return nil unless editions

      available = editions.keys.map(&:to_i).sort
      start = [current_edition(online_date, year), available.last].min
      candidates = available.select { |y| y >= start }
      candidates = available if candidates.empty?

      edition = candidates.min_by do |y|
        info = editions[y] || editions[y.to_s]
        [info['top'].to_f, -info['jif'].to_f]
      end
      info = editions[edition] || editions[edition.to_s]
      info.merge('edition' => edition, 'stars' => stars_for(info['top'].to_f))
    end

    # {{ entry.journal | jcr: entry.year, entry.online_date }}
    module Filter
      def jcr(journal, year, online_date = nil)
        JcrRanking.lookup(@context.registers[:site], journal, year, online_date)
      end
    end

    # site.data['jcr_summary']: counts of international journal papers per star level.
    class SummaryGenerator < Generator
      safe true
      priority :normal

      def generate(site)
        scholar = site.config['scholar'] || {}
        source = (scholar['source'] || '/_bibliography/').sub(%r{\A/}, '')
        path = File.join(site.source, source, scholar['bibliography'] || 'papers.bib')
        return unless File.exist?(path) && site.data['jcr']

        counts = Hash.new(0)
        core = Hash.new { |h, k| h[k] = { 'count' => 0, 'acronyms' => [] } }
        BibTeX.open(path, filter: nil).data.each do |entry|
          next unless entry.respond_to?(:fields)

          if entry.field?(:core_rank)
            row = core[entry[:core_rank].to_s]
            row['count'] += 1
            acronym = entry[:core_acronym].to_s
            row['acronyms'] |= [acronym] unless acronym.empty?
          end
          next unless entry[:pubtype].to_s == 'intl_journal'

          info = JcrRanking.lookup(site, entry[:journal].to_s, entry[:year].to_s, entry[:online_date].to_s)
          counts[info['stars']] += 1 if info
        end
        site.data['core_summary'] = core.sort.map { |rank, row| row.merge('rank' => rank) }

        site.data['jcr_summary'] = [
          { 'stars' => 4, 'label' => 'Top 5%' },
          { 'stars' => 3, 'label' => 'Top 5–10%' },
          { 'stars' => 2, 'label' => 'Top 10–25%' },
          { 'stars' => 1, 'label' => 'Top 25–50%' },
        ].map { |row| row.merge('count' => counts[row['stars']]) }
      end
    end
  end
end

Liquid::Template.register_filter(Jekyll::JcrRanking::Filter)
