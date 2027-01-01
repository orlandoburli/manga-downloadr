module MangaDownloadr
  class Chapters < DownloadrClient
    def initialize(domain, root_uri, cache_http)
      @root_uri = root_uri
      super(domain, cache_http)
    end

    def fetch
      get @root_uri do |html|
        print "Hey"
        nodes = html.css("#chapterlist ul li div div a")
        print nodes
        nodes.map { |node| node["href"] }
      end
    end
  end
end
