;;; elfeed-config.el --- elfeed configuration -*- lexical-binding: t -*-
;;; Commentary:
;;; Code:

;; Pull in the elfeed package
(use-package elfeed
  :ensure t
  :bind (("C-c f" . #'elfeed)
         :map elfeed-search-mode-map
         ("$" . #'elfeed-log-show))
  :custom
  ;; List of all feeds that I should fetch and care about
  ;; The cdr (tail of list) will be symbols attached to anything coming from that
  ;; particular feed.
  (elfeed-feeds '(("https://raven.hallsby.com/feed.xml" personal blog)
                  ("https://xkcd.com/atom.xml" comic webcomic)
                  ("https://guix.gnu.org/feeds/blog.atom" gnu guile guix reproducible)
                  ("https://shepherding.services/news/feed.xml" gnu guile guix shepherd)
                  ("https://protesilaos.com/codelog.xml" emacs blog)
                  ("https://xeiaso.net/blog.rss" nixos reproducible blog)
                  ("https://ag91.github.io/rss.xml" emacs nyxt blog)
                  ("https://nyxt.atlas.engineer/feed" nyxt lisp blog)
                  ("https://rss.acm.org/technews/TechNews.xml" ACM research news)
                  ("https://wingolog.org/feed/atom" guile compilers blog)
                  ("https://karthinks.com/index.xml" emacs blog)
                  ("https://nickw.io/api/rss.xml" compilers systems blog)
                  ("https://www.cs.cornell.edu/~asampson/blog.xml" systems languages research blog)
                  ("https://spritely.institute/feed.xml" systems guile guix blog)
                  ("https://fasterthanli.me/index.xml" systems blog)
                  ("https://ferd.ca/feed.rss" systems erlang languages blog)
                  ("https://tymoon.eu/api/reader/atom" languages lisp blog)
                  ("https://lisp-journey.gitlab.io/blog/index.xml" lisp blog)
                  ("https://www.masteringemacs.org/feed" emacs)
                  ("https://bernsteinbear.com/feed.xml" compilers languages blog)
                  ("https://www.cs.cmu.edu/~pavlo/blog/feed.xml" databases systems blog)
                  ("https://kubuszok.com/feed.xml" functional scala blog)
                  ("https://gnuplotting.org/feed/index.xml" research reproducible blog)
                  ("https://unixism.net/feed/" linux systems blog)
                  ("https://aartaka.me/rss.xml" systems lisp blog)
                  ("https://fzakaria.com/feed.xml" systems nix build-system blog)
                  ("https://zipcpu.com/feed.xml" hardware systems verification blog)
                  ("https://tansanrao.com/feed.xml" systems blog)
                  ("https://ziglang.org/devlog/index.xml" systems languages blog)
                  ("https://blog.maximeheckel.com/rss.xml" systems graphics blog)
                  ("https://gautiersblog.blogspot.com/feeds/posts/default/-/Ada" languages ada blog)
                  ("https://bsdly.blogspot.com/feeds/posts/default" systems bsd blog)
                  ("https://dataswamp.org/~solene/rss-html.xml" systems qubes bsd lisp blog)
                  ("https://mcyoung.xyz/feed.xml" systems blog)
                  ("https://matklad.github.io/feed.xml" languages zig blog)
                  ("https://eli.thegreenplace.net/feeds/all.atom.xml" blog)
                  ("https://www.philipzucker.com/feed.xml" languages datalog egg egraphs databases systems blog)
                  ("https://blog.waleedkhan.name/feed.xml" languages datalog compilers blog)
                  ("https://smallcultfollowing.com/babysteps/index.xml" languages compilers rust blog)
                  ("https://kirn.io/blog/index.xml" compilers systems blog)
                  ("https://tigerbeetle.com/blog/atom.xml" databases systems zig blog)
                  ("https://planet.guix.gnu.org/atom.xml" guix guile reproducible)
                  ("https://pagedout.institute/atom.xml" systems blog)
                  ("https://mcmichen.cc/feed.xml" systems compilers languages)
                  ("https://griffinberlste.in/blog/atom.xml" hardware languages blog)
                  ("https://rachit.pl/post/atom.xml" hardware languages blog)
                  ("https://essenceia.github.io/index.xml" hardware asic blog)
                  ("https://www.futurile.net/feeds/all.atom.xml" guix guile reproducible blog)
                  ("https://emacsredux.com/atom.xml" emacs)
                  ("https://ekaitz.elenq.tech/feeds/all.atom.xml" guix reproducible mes bootstrap blog)
                  ("https://justine.lol/rss.xml" systems compilers blog)
                  ("https://yazandaba.hashnode.dev/rss.xml" compilers blog)
                  ("https://cfallin.org/feed.xml" compilers blog)
                  ("https://www.cs.cornell.edu/~asampson/blog.xml" languages compilers hardware blog)
                  ("https://sibexi.co/atom.xml" systems blog)
                  ("https://blog.sheerluck.dev/atom.xml" rust blog)
                  ("https://haskellforall.com/rss.xml" haskell nix languages blog)
                  ("https://www.rntz.net/blog/atom.xml" datalog databases functional languages blog)
                  ("https://trop.in/feed/blog.xml" guix guile reproducible blog)
                  ("https://www.jamescherti.com/feed" emacs git linux blog)
                  ("https://rust-glancer.github.io/atom.xml" languages systems rust compilers)
                  ("https://xania.org/feed.atom" compilers systems blog) ; Matt Godbolt
                  ("https://planet.scheme.org/atom.xml" languages scheme compilers)
                  ("https://dustycloud.org/blog/index.xml" languages scheme compilers blog)
                  ("https://chellipse.xyz/rss.xml" hpc blog)
                  ("https://blog.flix.dev/atom.xml" languages systems compilers)
                  ("https://atillahallsby.com/feed/" blog rhetoric research)))
  ;; NOTE: Make elfeed use Emacs' built-in url-retrieve function rather than cURL.
  ;; This is significantly faster, but only works on Emacsen running on Linux
  ;; and Emacsen that are compiled with GNUTLS support
  ;; (see system-configuration-features).
  (elfeed-use-curl 'nil)
  ;; Raise the timeout for some sites which are very slow.
  (url-queue-timeout 30))

;; Prettify the elfeed buffer, making some things easier to read
(use-package elfeed-goodies
  :ensure t
  :after (elfeed)
  :config
  (elfeed-goodies/setup))

(provide 'elfeed-config)
;;; elfeed-config.el ends here
