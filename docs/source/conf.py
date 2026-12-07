# Copyright 2023--present rgconf developers
import importlib.util

project = "rgconf"
copyright = "2023--present rgconf developers"
author = "rgconf developers"
release = "0.2.1"
extensions = []
if importlib.util.find_spec("sphinx_sitemap"):
    extensions.append("sphinx_sitemap")
    sitemap_url_scheme = "{link}"
templates_path = []
exclude_patterns = []
html_theme = "alabaster"
html_title = "rgconf 0.2.1"
html_baseurl = "https://omnipotentrpc.github.io/rgconf/"
html_extra_path = [".nojekyll", "robots.txt", "../llms.txt", "../llms-full.txt"]
