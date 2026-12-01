const String opmlTestFile = '''
<?xml version="1.0" encoding="UTF-8"?>
<opml version="2.0">
  <head><title>Test</title></head>
  <body>
    <outline type="rss" text="Planet Money" xmlUrl="https://feeds.npr.org/510289/podcast.xml"/>
    <outline type="rss" text="Cortex" xmlUrl="https://www.relay.fm/cortex/feed"/>
    <outline type="rss" text="Hardcore History" xmlUrl="http://feeds.feedburner.com/dancarlin/history"/>
    <outline type="rss" text="Up First" xmlUrl="https://feeds.npr.org/510318/podcast.xml"/>
    <outline type="rss" text="Deleted Show" xmlUrl="https://httpbin.org/status/404"/>
    <outline type="rss" text="99% Invisible" xmlUrl="https://feeds.99percentinvisible.org/99percentinvisible"/>
    <outline type="rss" text="Global News Podcast" xmlUrl="https://podcasts.files.bbci.co.uk/p02nq0gn.rss"/>
    <outline type="rss" text="Accidental Tech Podcast" xmlUrl="https://atp.fm/rss"/>
    <outline type="rss" text="Huberman Lab" xmlUrl="https://feeds.megaphone.fm/hubermanlab"/>
    <outline type="rss" text="Expired Patreon Show" xmlUrl="https://httpbin.org/status/401"/>
    <outline type="rss" text="Fresh Air" xmlUrl="https://feeds.npr.org/381444908/podcast.xml"/>
    <outline type="rss" text="Connected" xmlUrl="https://www.relay.fm/connected/feed"/>
    <outline type="rss" text="Acquired" xmlUrl="https://feeds.transistor.fm/acquired"/>
    <outline type="rss" text="Newshour" xmlUrl="https://podcasts.files.bbci.co.uk/p002vsnk.rss"/>
    <outline type="rss" text="Wait Wait" xmlUrl="https://feeds.npr.org/344098539/podcast.xml"/>
    <outline type="rss" text="Not A Podcast" xmlUrl="https://example.com"/>
    <outline type="rss" text="StarTalk" xmlUrl="https://feeds.simplecast.com/4T39_jAj"/>
    <outline type="rss" text="Upgrade" xmlUrl="https://www.relay.fm/upgrade/feed"/>
    <outline type="rss" text="TED Radio Hour" xmlUrl="https://feeds.npr.org/510298/podcast.xml"/>
    <outline type="rss" text="Lex Fridman Podcast" xmlUrl="https://lexfridman.com/feed/podcast/"/>
    <outline type="rss" text="Clockwise" xmlUrl="https://www.relay.fm/clockwise/feed"/>
    <outline type="rss" text="Mac Power Users" xmlUrl="https://www.relay.fm/mpu/feed"/>
    <outline type="rss" text="Syntax" xmlUrl="https://feed.syntax.fm/"/>
    <outline type="rss" text="The Daily" xmlUrl="https://feeds.simplecast.com/54nAGcIl"/>
  </body>
</opml>
''';
