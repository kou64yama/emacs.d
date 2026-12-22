((alert :source "elpaca-menu-lock-file" :recipe (:package "alert" :repo "jwiegley/alert" :host github :type git :protocol https :files (:defaults) :ref "31fc56855289d0846e73d7ca9b84b628aeac16a0"))
 (gntp :source "elpaca-menu-lock-file" :recipe (:package "gntp" :repo "tekai/gntp.el" :host github :type git :protocol https :files (:defaults) :ref "767571135e2c0985944017dc59b0be79af222ef5"))
 (log4e :source "elpaca-menu-lock-file" :recipe (:package "log4e" :repo "aki2o/log4e" :host github :type git :protocol https :files (:defaults) :ref "6d71462df9bf595d3861bfb328377346aceed422"))
 (exec-path-from-shell :source "elpaca-menu-lock-file" :recipe (:package "exec-path-from-shell" :repo "purcell/exec-path-from-shell" :host github :type git :protocol https :files (:defaults) :wait t :ref "6146fdc16e9882df270be7e58ae8d628032d6bc4"))
 (kkp :source "elpaca-menu-lock-file" :recipe (:package "kkp" :repo "benotn/kkp" :host github :type git :protocol https :files (:defaults) :ref "f6e9f8166995591a3ac1f62c79deebe93865ac49"))
 (olivetti :source "elpaca-menu-lock-file" :recipe (:package "olivetti" :repo "rnkn/olivetti" :host github :type git :protocol https :files (:defaults) :ref "d2ccae56b442d9c5b06dd2481057abbd7eb82551"))
 (markdown-mode :source "elpaca-menu-lock-file" :recipe (:package "markdown-mode" :repo "jrblevin/markdown-mode" :host github :type git :protocol https :files (:defaults) :ref "f5d520b3ee7722dd2231ab586ba51d8eb166e49b"))
 (drag-stuff :source "elpaca-menu-lock-file" :recipe (:package "drag-stuff" :repo "rejeep/drag-stuff.el" :host github :type git :protocol https :files (:defaults) :ref "6d06d846cd37c052d79acd0f372c13006aa7e7c8"))
 (expand-region :source "elpaca-menu-lock-file" :recipe (:package "expand-region" :repo "magnars/expand-region.el" :host github :type git :protocol https :files (:defaults) :ref "351279272330cae6cecea941b0033a8dd8bcc4e8"))
 (multiple-cursors :source "elpaca-menu-lock-file" :recipe (:package "multiple-cursors" :repo "magnars/multiple-cursors.el" :host github :type git :protocol https :files (:defaults) :ref "a2babbea61afecb00db118c79d4afec5b0ead44d"))
 (acp :source "elpaca-menu-lock-file" :recipe
      (:package "acp" :fetcher github :repo "xenodium/acp.el" :files
                ("*.el" "*.el.in" "dir" "*.info" "*.texi" "*.texinfo" "doc/dir"
                 "doc/*.info" "doc/*.texi" "doc/*.texinfo" "lisp/*.el"
                 "docs/dir" "docs/*.info" "docs/*.texi" "docs/*.texinfo"
                 (:exclude ".dir-locals.el" "test.el" "tests.el" "*-test.el"
                           "*-tests.el" "LICENSE" "README*" "*-pkg.el"))
                :source "MELPA" :id acp :type git :protocol https :inherit t
                :depth treeless :ref "d88257acea098a4777366a42c177a27f0b2ca103"))
 (agent-shell :source "elpaca-menu-lock-file" :recipe
              (:package "agent-shell" :fetcher github :repo
                        "xenodium/agent-shell" :files
                        ("*.el" "*.el.in" "dir" "*.info" "*.texi" "*.texinfo"
                         "doc/dir" "doc/*.info" "doc/*.texi" "doc/*.texinfo"
                         "lisp/*.el" "docs/dir" "docs/*.info" "docs/*.texi"
                         "docs/*.texinfo"
                         (:exclude ".dir-locals.el" "test.el" "tests.el"
                                   "*-test.el" "*-tests.el" "LICENSE" "README*"
                                   "*-pkg.el"))
                        :source "MELPA" :id agent-shell :host github :ref
                        "3373f1b432bef5b2736f39880106b39ed62e902c" :type git
                        :protocol https :inherit t :depth treeless))
 (cape :source "elpaca-menu-lock-file" :recipe
       (:package "cape" :repo "minad/cape" :fetcher github :files
                 ("*.el" "*.el.in" "dir" "*.info" "*.texi" "*.texinfo" "doc/dir"
                  "doc/*.info" "doc/*.texi" "doc/*.texinfo" "lisp/*.el"
                  "docs/dir" "docs/*.info" "docs/*.texi" "docs/*.texinfo"
                  (:exclude ".dir-locals.el" "test.el" "tests.el" "*-test.el"
                            "*-tests.el" "LICENSE" "README*" "*-pkg.el"))
                 :source "MELPA" :id cape :host github :ref
                 "50bc6187daf9af9df1a802fcbbd91fe4b952fc69" :type git :protocol
                 https :inherit t :depth treeless))
 (catppuccin-theme :source "elpaca-menu-lock-file" :recipe
                   (:package "catppuccin-theme" :id catppuccin-theme
                    :host github :repo "catppuccin/emacs" :type git
                    :protocol https :inherit t :depth treeless
                    :ref "56c3cbe1fee8b04dd7331738df1a0b9bdc6f71bd"))
 (compat :source "elpaca-menu-lock-file" :recipe
         (:package "compat" :repo "emacs-compat/compat" :tar "31.1.0.0" :host
                   github :files ("*" (:exclude ".git")) :source "GNU ELPA" :id
                   compat :ref "90880f81419577e1d3f68424d2a3adf31e6d663e" :type
                   git :protocol https :inherit t :depth treeless))
 (consult :source "elpaca-menu-lock-file" :recipe
          (:package "consult" :repo "minad/consult" :fetcher github :files
                    ("*.el" "*.el.in" "dir" "*.info" "*.texi" "*.texinfo"
                     "doc/dir" "doc/*.info" "doc/*.texi" "doc/*.texinfo"
                     "lisp/*.el" "docs/dir" "docs/*.info" "docs/*.texi"
                     "docs/*.texinfo"
                     (:exclude ".dir-locals.el" "test.el" "tests.el" "*-test.el"
                               "*-tests.el" "LICENSE" "README*" "*-pkg.el"))
                    :source "MELPA" :id consult :host github :ref
                    "a64569f377b8bc0f62e1d2ae0f3ee48ba4a7cc1c" :type git
                    :protocol https :inherit t :depth treeless))
 (corfu :source "elpaca-menu-lock-file" :recipe
        (:package "corfu" :repo "minad/corfu" :files
                  (:defaults "extensions/*.el") :fetcher github :source "MELPA"
                  :id corfu :host github :ref
                  "af957ae36f7cc9726aa7fe51d37e5d4643e8854a" :type git :protocol
                  https :inherit t :depth treeless))
 (elpaca :source
   "elpaca-menu-lock-file" :recipe
   (:source "Init file" :package "elpaca" :id elpaca :repo
            "https://github.com/progfolio/elpaca.git" :ref
            "c16559abef25f0210b36dc1c789d2632d1b39d7f" :depth 1 :inherit ignore
            :files (:defaults "elpaca-test.el" (:exclude "extensions")) :build
            (:not elpaca-activate) :type git :protocol https))
 (elpaca-use-package :source "elpaca-menu-lock-file" :recipe
                     (:package "elpaca-use-package" :wait t :repo
                               "https://github.com/progfolio/elpaca.git" :files
                               ("extensions/elpaca-use-package.el") :main
                               "extensions/elpaca-use-package.el" :build
                               (:not elpaca-source elpaca-build-docs) :source
                               "Elpaca extensions" :id elpaca-use-package :type
                               git :protocol https :inherit t :depth treeless
                               :ref "c16559abef25f0210b36dc1c789d2632d1b39d7f"))
 (emacsql :source "elpaca-menu-lock-file" :recipe
          (:package "emacsql" :fetcher github :repo "magit/emacsql" :files
                    (:defaults "README.org") :source "MELPA" :id emacsql :type
                    git :protocol https :inherit t :depth treeless :ref
                    "7a4c607912c8fdd1fca4def4915d68f43b12d4da"))
 (embark :source "elpaca-menu-lock-file" :recipe
         (:package "embark" :repo "oantolin/embark" :fetcher github :files
                   ("embark.el" "embark-org.el" "embark.texi") :source "MELPA"
                   :id embark :host github :ref
                   "87e53827cf6659dcc4ac4e54be9af34aeca44f6e" :type git
                   :protocol https :inherit t :depth treeless))
 (embark-consult :source "elpaca-menu-lock-file" :recipe
                 (:package "embark-consult" :repo "oantolin/embark" :fetcher
                           github :files ("embark-consult.el") :source "MELPA"
                           :id embark-consult :host github :ref
                           "87e53827cf6659dcc4ac4e54be9af34aeca44f6e" :type git
                           :protocol https :inherit t :depth treeless))
 (ghostel :source "elpaca-menu-lock-file" :recipe
          (:package "ghostel" :fetcher github :repo "dakra/ghostel" :files
                    (:defaults "etc" "src" "vendor" "build.zig" "build.zig.zon"
                               "symbols.map")
                    :source "MELPA" :id ghostel :host github :ref
                    "bb3c15d122ff6349d4e5960afbfbe0f34c9adb51" :type git
                    :protocol https :inherit t :depth treeless))
 (marginalia :source "elpaca-menu-lock-file" :recipe
             (:package "marginalia" :fetcher github :repo "minad/marginalia"
                       :files
                       ("*.el" "*.el.in" "dir" "*.info" "*.texi" "*.texinfo"
                        "doc/dir" "doc/*.info" "doc/*.texi" "doc/*.texinfo"
                        "lisp/*.el" "docs/dir" "docs/*.info" "docs/*.texi"
                        "docs/*.texinfo"
                        (:exclude ".dir-locals.el" "test.el" "tests.el"
                                  "*-test.el" "*-tests.el" "LICENSE" "README*"
                                  "*-pkg.el"))
                       :source "MELPA" :id marginalia :host github :ref
                       "9b4e59268028a1e1355d645a5231e427d7fc58f9" :type git
                       :protocol https :inherit t :depth treeless))
 (nerd-icons :source "elpaca-menu-lock-file" :recipe
             (:package "nerd-icons" :repo "rainstormstudio/nerd-icons.el"
                       :fetcher github :files (:defaults "data") :source "MELPA"
                       :id nerd-icons :host github :ref
                       "760ea462e5edd431ec530e4d3a6abb7a4e05f95b" :type git
                       :protocol https :inherit t :depth treeless))
 (nerd-icons-corfu :source "elpaca-menu-lock-file" :recipe
                   (:package "nerd-icons-corfu" :fetcher github :repo
                             "LuigiPiucco/nerd-icons-corfu" :files
                             ("*.el" "*.el.in" "dir" "*.info" "*.texi"
                              "*.texinfo" "doc/dir" "doc/*.info" "doc/*.texi"
                              "doc/*.texinfo" "lisp/*.el" "docs/dir"
                              "docs/*.info" "docs/*.texi" "docs/*.texinfo"
                              (:exclude ".dir-locals.el" "test.el" "tests.el"
                                        "*-test.el" "*-tests.el" "LICENSE"
                                        "README*" "*-pkg.el"))
                             :source "MELPA" :id nerd-icons-corfu :host github
                             :ref "9b089b31a810328d9b740b35a19eb796eb7a2d8a"
                             :type git :protocol https :inherit t :depth
                             treeless))
 (orderless :source "elpaca-menu-lock-file" :recipe
            (:package "orderless" :repo "oantolin/orderless" :fetcher github
                      :files
                      ("*.el" "*.el.in" "dir" "*.info" "*.texi" "*.texinfo"
                       "doc/dir" "doc/*.info" "doc/*.texi" "doc/*.texinfo"
                       "lisp/*.el" "docs/dir" "docs/*.info" "docs/*.texi"
                       "docs/*.texinfo"
                       (:exclude ".dir-locals.el" "test.el" "tests.el"
                                 "*-test.el" "*-tests.el" "LICENSE" "README*"
                                 "*-pkg.el"))
                      :source "MELPA" :id orderless :host github :ref
                      "d177e267f07817a6cb590a81b4ff4e2fca0ce76a" :type git
                      :protocol https :inherit t :depth treeless))
 (org-appear :source "elpaca-menu-lock-file" :recipe
             (:package "org-appear" :fetcher github :repo "awth13/org-appear"
                       :files
                       ("*.el" "*.el.in" "dir" "*.info" "*.texi" "*.texinfo"
                        "doc/dir" "doc/*.info" "doc/*.texi" "doc/*.texinfo"
                        "lisp/*.el" "docs/dir" "docs/*.info" "docs/*.texi"
                        "docs/*.texinfo"
                        (:exclude ".dir-locals.el" "test.el" "tests.el"
                                  "*-test.el" "*-tests.el" "LICENSE" "README*"
                                  "*-pkg.el"))
                       :source "MELPA" :id org-appear :host github :type git
                       :protocol https :inherit t :depth treeless :ref
                       "77d23efec5f5c25fc0798364d2b51a3ce3d8d518"))
 (org-bars :source "elpaca-menu-lock-file" :recipe
           (:source "User Declaration" :package "org-bars" :id org-bars :host
                    github :repo "tonyaldon/org-bars" :type git :protocol https
                    :inherit t :depth treeless :ref
                    "59ff8976ce789c0c594fd4756cbeb5354b6178d2"))
 (org-modern :source "elpaca-menu-lock-file" :recipe
             (:package "org-modern" :repo "minad/org-modern" :fetcher github
                       :files
                       ("*.el" "*.el.in" "dir" "*.info" "*.texi" "*.texinfo"
                        "doc/dir" "doc/*.info" "doc/*.texi" "doc/*.texinfo"
                        "lisp/*.el" "docs/dir" "docs/*.info" "docs/*.texi"
                        "docs/*.texinfo"
                        (:exclude ".dir-locals.el" "test.el" "tests.el"
                                  "*-test.el" "*-tests.el" "LICENSE" "README*"
                                  "*-pkg.el"))
                       :source "MELPA" :id org-modern :host github :type git
                       :protocol https :inherit t :depth treeless :ref
                       "5133c3ccbc494f51fd687a31166098f33d471c95"))
 (org-roam :source "elpaca-menu-lock-file" :recipe
           (:package "org-roam" :fetcher github :repo "org-roam/org-roam" :files
                     (:defaults "extensions/*") :source "MELPA" :id org-roam
                     :host github :type git :protocol https :inherit t :depth
                     treeless :ref "903bd4ec56d29247990d005ed9052c201e18b812"))
 (org-roam-ui :source "elpaca-menu-lock-file" :recipe
              (:package "org-roam-ui" :fetcher github :repo
                        "org-roam/org-roam-ui" :files (:defaults "out") :source
                        "MELPA" :id org-roam-ui :host github :type git :protocol
                        https :inherit t :depth treeless :ref
                        "2894dcbf56d2eca8d3cae2b1ae183f51724b5db6"))
 (posframe :source "elpaca-menu-lock-file" :recipe
           (:package "posframe" :fetcher github :repo "tumashu/posframe" :files
                     ("*.el" "*.el.in" "dir" "*.info" "*.texi" "*.texinfo"
                      "doc/dir" "doc/*.info" "doc/*.texi" "doc/*.texinfo"
                      "lisp/*.el" "docs/dir" "docs/*.info" "docs/*.texi"
                      "docs/*.texinfo"
                      (:exclude ".dir-locals.el" "test.el" "tests.el"
                                "*-test.el" "*-tests.el" "LICENSE" "README*"
                                "*-pkg.el"))
                     :source "MELPA" :id posframe :host github :ref
                     "1a6a25c58559ef43821a071c43b23de5cbc3cc3a" :type git
                     :protocol https :inherit t :depth treeless))
 (shell-maker :source "elpaca-menu-lock-file" :recipe
              (:package "shell-maker" :fetcher github :repo
                        "xenodium/shell-maker" :files
                        ("*.el" "*.el.in" "dir" "*.info" "*.texi" "*.texinfo"
                         "doc/dir" "doc/*.info" "doc/*.texi" "doc/*.texinfo"
                         "lisp/*.el" "docs/dir" "docs/*.info" "docs/*.texi"
                         "docs/*.texinfo"
                         (:exclude ".dir-locals.el" "test.el" "tests.el"
                                   "*-test.el" "*-tests.el" "LICENSE" "README*"
                                   "*-pkg.el"))
                        :source "MELPA" :id shell-maker :type git :protocol
                        https :inherit t :depth treeless :ref
                        "6745635b4f5e62c3fe07a0f09b8dd4d92b79839d"))
 (simple-httpd :source "elpaca-menu-lock-file" :recipe
               (:package "simple-httpd" :repo "skeeto/emacs-web-server" :fetcher
                         github :files
                         ("*.el" "*.el.in" "dir" "*.info" "*.texi" "*.texinfo"
                          "doc/dir" "doc/*.info" "doc/*.texi" "doc/*.texinfo"
                          "lisp/*.el" "docs/dir" "docs/*.info" "docs/*.texi"
                          "docs/*.texinfo"
                          (:exclude ".dir-locals.el" "test.el" "tests.el"
                                    "*-test.el" "*-tests.el" "LICENSE" "README*"
                                    "*-pkg.el"))
                         :source "MELPA" :id simple-httpd :type git :protocol
                         https :inherit t :depth treeless :ref
                         "f3bf2c85149a316f6f806198ba1f560a04031b87"))
 (tempel :source "elpaca-menu-lock-file" :recipe
         (:package "tempel" :repo "minad/tempel" :fetcher github :files
                   ("*.el" "*.el.in" "dir" "*.info" "*.texi" "*.texinfo"
                    "doc/dir" "doc/*.info" "doc/*.texi" "doc/*.texinfo"
                    "lisp/*.el" "docs/dir" "docs/*.info" "docs/*.texi"
                    "docs/*.texinfo"
                    (:exclude ".dir-locals.el" "test.el" "tests.el" "*-test.el"
                              "*-tests.el" "LICENSE" "README*" "*-pkg.el"))
                   :source "MELPA" :id tempel :host github :ref
                   "9299c5d0f35dbb02de2565404a082224c4d11654" :type git
                   :protocol https :inherit t :depth treeless))
 (tempel-collection :source "elpaca-menu-lock-file" :recipe
                    (:package "tempel-collection" :repo
                              "Crandel/tempel-collection" :fetcher github :files
                              (:defaults "templates") :source "MELPA" :id
                              tempel-collection :host github :ref
                              "5b9dd2385c9750746021ee897a482d9be5ce4a28" :type
                              git :protocol https :inherit t :depth treeless))
 (vertico :source "elpaca-menu-lock-file" :recipe
          (:package "vertico" :repo "minad/vertico" :files
                    (:defaults "extensions/vertico-*.el") :fetcher github
                    :source "MELPA" :id vertico :host github :ref
                    "9ab32eb91b55a07ab5c72d53578f3970a265fe95" :type git
                    :protocol https :inherit t :depth treeless))
 (vertico-posframe :source "elpaca-menu-lock-file" :recipe
                   (:package "vertico-posframe" :repo "tumashu/vertico-posframe"
                             :tar "0.9.2" :host github :files
                             ("*" (:exclude ".git")) :source "GNU ELPA" :id
                             vertico-posframe :ref
                             "bc0d9caf16ecf48605a3f156b8cc559c51959b15" :type
                             git :protocol https :inherit t :depth treeless))
 (cond-let :source "elpaca-menu-lock-file" :recipe (:package "cond-let" :fetcher github :repo "tarsius/cond-let" :files ("*.el" "*.el.in" "dir" "*.info" "*.texi" "*.texinfo" "doc/dir" "doc/*.info" "doc/*.texi" "doc/*.texinfo" "lisp/*.el" "docs/dir" "docs/*.info" "docs/*.texi" "docs/*.texinfo" (:exclude ".dir-locals.el" "test.el" "tests.el" "*-test.el" "*-tests.el" "LICENSE" "README*" "*-pkg.el")) :source "MELPA" :id cond-let :type git :protocol https :inherit t :depth treeless :ref "b992b54d3958c1f76abb05ecd6f60c645aefd647"))
 (diff-hl :source "elpaca-menu-lock-file" :recipe (:package "diff-hl" :fetcher github :repo "dgutov/diff-hl" :files ("*.el" "*.el.in" "dir" "*.info" "*.texi" "*.texinfo" "doc/dir" "doc/*.info" "doc/*.texi" "doc/*.texinfo" "lisp/*.el" "docs/dir" "docs/*.info" "docs/*.texi" "docs/*.texinfo" (:exclude ".dir-locals.el" "test.el" "tests.el" "*-test.el" "*-tests.el" "LICENSE" "README*" "*-pkg.el")) :source "MELPA" :id diff-hl :host github :type git :protocol https :inherit t :depth treeless :ref "768b8f16943a85e096930ac0b5982ef681fcef30"))
 (llama :source "elpaca-menu-lock-file" :recipe (:package "llama" :fetcher github :repo "tarsius/llama" :files ("llama.el" ".dir-locals.el") :source "MELPA" :id llama :type git :protocol https :inherit t :depth treeless :ref "6850d0c91b629da14fdff2300c222289d1a0029a"))
 (magit :source "elpaca-menu-lock-file" :recipe (:package "magit" :fetcher github :repo "magit/magit" :files ("lisp/magit*.el" "lisp/git-*.el" "docs/magit.texi" "docs/AUTHORS.md" "LICENSE" ".dir-locals.el" ("githooks" "githooks/*") (:exclude "lisp/magit-section.el")) :source "MELPA" :id magit :host github :type git :protocol https :inherit t :depth treeless :ref "bb4eb3011d6fd94df3fe4eeb26ec073e3c46c396"))
 (magit-section :source "elpaca-menu-lock-file" :recipe (:package "magit-section" :fetcher github :repo "magit/magit" :files ("lisp/magit-section.el" "docs/magit-section.texi") :source "MELPA" :id magit-section :type git :protocol https :inherit t :depth treeless :ref "bb4eb3011d6fd94df3fe4eeb26ec073e3c46c396"))
 (websocket :source "elpaca-menu-lock-file" :recipe
            (:package "websocket" :repo "ahyatt/emacs-websocket" :fetcher github
                      :files
                      ("*.el" "*.el.in" "dir" "*.info" "*.texi" "*.texinfo"
                       "doc/dir" "doc/*.info" "doc/*.texi" "doc/*.texinfo"
                       "lisp/*.el" "docs/dir" "docs/*.info" "docs/*.texi"
                       "docs/*.texinfo"
                       (:exclude ".dir-locals.el" "test.el" "tests.el"
                                 "*-test.el" "*-tests.el" "LICENSE" "README*"
                                 "*-pkg.el"))
                      :source "MELPA" :id websocket :type git :protocol https
                      :inherit t :depth treeless :ref
                      "7fb3686dd02aed5bd52bc847ef26a4346f149456"))
 (with-editor :source "elpaca-menu-lock-file" :recipe (:package "with-editor" :fetcher github :repo "magit/with-editor" :files ("*.el" "*.el.in" "dir" "*.info" "*.texi" "*.texinfo" "doc/dir" "doc/*.info" "doc/*.texi" "doc/*.texinfo" "lisp/*.el" "docs/dir" "docs/*.info" "docs/*.texi" "docs/*.texinfo" (:exclude ".dir-locals.el" "test.el" "tests.el" "*-test.el" "*-tests.el" "LICENSE" "README*" "*-pkg.el")) :source "MELPA" :id with-editor :type git :protocol https :inherit t :depth treeless :ref "c4629bb44e54eb24fa3cd8b99779d7cb8f14d868"))
 (dash :source "elpaca-menu-lock-file" :recipe (:package "dash" :fetcher github :repo "magnars/dash.el" :files ("dash.el" "dash.texi") :source "MELPA" :id dash :type git :protocol https :inherit t :depth treeless :ref "d746dd9edcb67a108818beb0cdc78dc1cb466832"))
 (doom-modeline :source "elpaca-menu-lock-file" :recipe (:package "doom-modeline" :repo "seagle0128/doom-modeline" :fetcher github :files ("*.el" "*.el.in" "dir" "*.info" "*.texi" "*.texinfo" "doc/dir" "doc/*.info" "doc/*.texi" "doc/*.texinfo" "lisp/*.el" "docs/dir" "docs/*.info" "docs/*.texi" "docs/*.texinfo" (:exclude ".dir-locals.el" "test.el" "tests.el" "*-test.el" "*-tests.el" "LICENSE" "README*" "*-pkg.el")) :source "MELPA" :id doom-modeline :host github :type git :protocol https :inherit t :depth treeless :ref "e832a868580d20e0e10cf62aa1ae8c5dac0aa6d5"))
 (f :source "elpaca-menu-lock-file" :recipe (:package "f" :fetcher github :repo "rejeep/f.el" :files ("*.el" "*.el.in" "dir" "*.info" "*.texi" "*.texinfo" "doc/dir" "doc/*.info" "doc/*.texi" "doc/*.texinfo" "lisp/*.el" "docs/dir" "docs/*.info" "docs/*.texi" "docs/*.texinfo" (:exclude ".dir-locals.el" "test.el" "tests.el" "*-test.el" "*-tests.el" "LICENSE" "README*" "*-pkg.el")) :source "MELPA" :id f :type git :protocol https :inherit t :depth treeless :ref "931b6d0667fe03e7bf1c6c282d6d8d7006143c52"))
 (s :source "elpaca-menu-lock-file" :recipe (:package "s" :fetcher github :repo "magnars/s.el" :files ("*.el" "*.el.in" "dir" "*.info" "*.texi" "*.texinfo" "doc/dir" "doc/*.info" "doc/*.texi" "doc/*.texinfo" "lisp/*.el" "docs/dir" "docs/*.info" "docs/*.texi" "docs/*.texinfo" (:exclude ".dir-locals.el" "test.el" "tests.el" "*-test.el" "*-tests.el" "LICENSE" "README*" "*-pkg.el")) :source "MELPA" :id s :type git :protocol https :inherit t :depth treeless :ref "d7c04b84d03481a1ed62ee13dbe595224ccbe57c"))
 (shrink-path :source "elpaca-menu-lock-file" :recipe (:package "shrink-path" :fetcher gitlab :repo "bennya/shrink-path.el" :files ("*.el" "*.el.in" "dir" "*.info" "*.texi" "*.texinfo" "doc/dir" "doc/*.info" "doc/*.texi" "doc/*.texinfo" "lisp/*.el" "docs/dir" "docs/*.info" "docs/*.texi" "docs/*.texinfo" (:exclude ".dir-locals.el" "test.el" "tests.el" "*-test.el" "*-tests.el" "LICENSE" "README*" "*-pkg.el")) :source "MELPA" :id shrink-path :type git :protocol https :inherit t :depth treeless :ref "c14882c8599aec79a6e8ef2d06454254bb3e1e41"))
 (ht :source "elpaca-menu-lock-file" :recipe
     (:package "ht" :fetcher github :repo "Wilfred/ht.el" :files
               ("*.el" "*.el.in" "dir" "*.info" "*.texi" "*.texinfo"
                "doc/dir" "doc/*.info" "doc/*.texi" "doc/*.texinfo"
                "lisp/*.el" "docs/dir" "docs/*.info" "docs/*.texi"
                "docs/*.texinfo"
                (:exclude ".dir-locals.el" "test.el" "tests.el"
                          "*-test.el" "*-tests.el" "LICENSE" "README*"
                          "*-pkg.el"))
               :source "MELPA" :id ht :type git :protocol https
               :inherit t :depth treeless :ref
               "1c49aad1c820c86f7ee35bf9fff8429502f60fef"))
 (org-ql :source "elpaca-menu-lock-file" :recipe
         (:package "org-ql" :fetcher github :repo "alphapapa/org-ql"
                   :files (:defaults (:exclude "helm-org-ql.el"))
                   :source "MELPA" :id org-ql :host github :type git
                   :protocol https :inherit t :depth treeless :ref
                   "4b8330a683c43bb4a2c64ccce8cd5a90c8b174ca"))
 (org-super-agenda :source "elpaca-menu-lock-file" :recipe
                   (:package "org-super-agenda" :fetcher github :repo
                             "alphapapa/org-super-agenda" :files
                             ("*.el" "*.el.in" "dir" "*.info" "*.texi"
                              "*.texinfo" "doc/dir" "doc/*.info"
                              "doc/*.texi" "doc/*.texinfo" "lisp/*.el"
                              "docs/dir" "docs/*.info" "docs/*.texi"
                              "docs/*.texinfo"
                              (:exclude ".dir-locals.el" "test.el"
                                        "tests.el" "*-test.el"
                                        "*-tests.el" "LICENSE"
                                        "README*" "*-pkg.el"))
                             :source "MELPA" :id org-super-agenda :type
                             git :protocol https :inherit t :depth
                             treeless :ref
                             "fb20ad9c8a9705aa05d40751682beae2d094e0fe"))
 (ov :source "elpaca-menu-lock-file" :recipe
     (:package "ov" :fetcher github :repo "emacsorphanage/ov" :files
               ("*.el" "*.el.in" "dir" "*.info" "*.texi" "*.texinfo"
                "doc/dir" "doc/*.info" "doc/*.texi" "doc/*.texinfo"
                "lisp/*.el" "docs/dir" "docs/*.info" "docs/*.texi"
                "docs/*.texinfo"
                (:exclude ".dir-locals.el" "test.el" "tests.el"
                          "*-test.el" "*-tests.el" "LICENSE" "README*"
                          "*-pkg.el"))
               :source "MELPA" :id ov :type git :protocol https
               :inherit t :depth treeless :ref
               "e2971ad986b6ac441e9849031d34c56c980cf40b"))
 (ts :source "elpaca-menu-lock-file" :recipe
     (:package "ts" :fetcher github :repo "alphapapa/ts.el" :files
               ("*.el" "*.el.in" "dir" "*.info" "*.texi" "*.texinfo"
                "doc/dir" "doc/*.info" "doc/*.texi" "doc/*.texinfo"
                "lisp/*.el" "docs/dir" "docs/*.info" "docs/*.texi"
                "docs/*.texinfo"
                (:exclude ".dir-locals.el" "test.el" "tests.el"
                          "*-test.el" "*-tests.el" "LICENSE" "README*"
                          "*-pkg.el"))
               :source "MELPA" :id ts :type git :protocol https
               :inherit t :depth treeless :ref
               "552936017cfdec89f7fc20c254ae6b37c3f22c5b")))
