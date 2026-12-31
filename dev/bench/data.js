window.BENCHMARK_DATA = {
  "lastUpdate": 1798740520249,
  "repoUrl": "https://github.com/davesnx/html_of_jsx",
  "entries": {
    "html_of_jsx Benchmarks": [
      {
        "commit": {
          "author": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "d61cd02fa1655bcb9931981dc0fbad56b1c7e7aa",
          "message": "Fix gh-pages: preserve benchmark data when publishing docs\n\nThe crazy-max/ghaction-github-pages action was force pushing an orphan\nbranch, which wiped out the benchmark data.js that was just committed\nby github-action-benchmark.\n\nSetting keep_history: true preserves existing files on gh-pages.",
          "timestamp": "2025-12-15T16:39:08Z",
          "tree_id": "9761b02abf0283bf9d64dc3fd44b59b124a1feb9",
          "url": "https://github.com/davesnx/html_of_jsx/commit/d61cd02fa1655bcb9931981dc0fbad56b1c7e7aa"
        },
        "date": 1765817223040,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "single_no_escape/loop_all",
            "value": 14489385.48,
            "unit": "ops/sec"
          },
          {
            "name": "single_no_escape/exception",
            "value": 17087226.9,
            "unit": "ops/sec"
          },
          {
            "name": "single_no_escape/tailrec",
            "value": 16493642.83,
            "unit": "ops/sec"
          },
          {
            "name": "single_no_escape/raphael",
            "value": 16578622.39,
            "unit": "ops/sec"
          },
          {
            "name": "two_no_escape/loop_all",
            "value": 13729668.57,
            "unit": "ops/sec"
          },
          {
            "name": "two_no_escape/exception",
            "value": 15271745.42,
            "unit": "ops/sec"
          },
          {
            "name": "two_no_escape/tailrec",
            "value": 14427563.24,
            "unit": "ops/sec"
          },
          {
            "name": "two_no_escape/raphael",
            "value": 14520641.07,
            "unit": "ops/sec"
          },
          {
            "name": "single_with_escape/loop_all",
            "value": 5925461.81,
            "unit": "ops/sec"
          },
          {
            "name": "single_with_escape/exception",
            "value": 6149835.09,
            "unit": "ops/sec"
          },
          {
            "name": "single_with_escape/tailrec",
            "value": 5871721.34,
            "unit": "ops/sec"
          },
          {
            "name": "single_with_escape/raphael",
            "value": 5632996.18,
            "unit": "ops/sec"
          },
          {
            "name": "two_with_escape/loop_all",
            "value": 3964315.67,
            "unit": "ops/sec"
          },
          {
            "name": "two_with_escape/exception",
            "value": 4455608.93,
            "unit": "ops/sec"
          },
          {
            "name": "two_with_escape/tailrec",
            "value": 4295385.29,
            "unit": "ops/sec"
          },
          {
            "name": "two_with_escape/raphael",
            "value": 3872180.76,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "dsnxmoreno@gmail.com",
            "name": "David Sancho",
            "username": "davesnx"
          },
          "committer": {
            "email": "noreply@github.com",
            "name": "GitHub",
            "username": "web-flow"
          },
          "distinct": true,
          "id": "5b99997e012b2240a6424ce3ff17f9f54d98706d",
          "message": "Merge pull request #36 from davesnx/issue_7",
          "timestamp": "2025-12-17T11:26:36+01:00",
          "tree_id": "209decf3ed25db92a62fac0f2daba5d6aa2c9fb6",
          "url": "https://github.com/davesnx/html_of_jsx/commit/5b99997e012b2240a6424ce3ff17f9f54d98706d"
        },
        "date": 1765967780662,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "escape_clean/no_escape",
            "value": 22466142.67,
            "unit": "ops/sec"
          },
          {
            "name": "escape_clean/JSX.escape",
            "value": 15780491.33,
            "unit": "ops/sec"
          },
          {
            "name": "escape_dirty/no_escape",
            "value": 23013325.83,
            "unit": "ops/sec"
          },
          {
            "name": "escape_dirty/JSX.escape",
            "value": 5647549.91,
            "unit": "ops/sec"
          },
          {
            "name": "optional_disabled_some/optional_disabled_some",
            "value": 8502795.5,
            "unit": "ops/sec"
          },
          {
            "name": "optional_disabled_none/optional_disabled_none",
            "value": 9493295.54,
            "unit": "ops/sec"
          },
          {
            "name": "optional_aria/optional_aria",
            "value": 7637310.26,
            "unit": "ops/sec"
          },
          {
            "name": "optional_multiple/optional_multiple",
            "value": 4751769.51,
            "unit": "ops/sec"
          },
          {
            "name": "fragment_three/fragment_three",
            "value": 14571961.78,
            "unit": "ops/sec"
          },
          {
            "name": "fragment_five/fragment_five",
            "value": 10544678.41,
            "unit": "ops/sec"
          },
          {
            "name": "dynamic_attrs_wrapper/dynamic_attrs_wrapper",
            "value": 4994711.04,
            "unit": "ops/sec"
          },
          {
            "name": "dynamic_attrs_article/dynamic_attrs_article",
            "value": 5775227.83,
            "unit": "ops/sec"
          },
          {
            "name": "large_static_page/large_static_page",
            "value": 66094.42,
            "unit": "ops/sec"
          },
          {
            "name": "render_to_string/render_to_string",
            "value": 30945694.01,
            "unit": "ops/sec"
          },
          {
            "name": "render_to_channel/render_to_channel",
            "value": 223809.31,
            "unit": "ops/sec"
          },
          {
            "name": "render_streaming/render_streaming",
            "value": 30241130.71,
            "unit": "ops/sec"
          },
          {
            "name": "scenario_trivial/trivial",
            "value": 30284455.51,
            "unit": "ops/sec"
          },
          {
            "name": "scenario_deep/deep_tree_50",
            "value": 14668.97,
            "unit": "ops/sec"
          },
          {
            "name": "scenario_shallow/shallow_tree",
            "value": 71723.6,
            "unit": "ops/sec"
          },
          {
            "name": "scenario_wide/wide_tree_100",
            "value": 4057.15,
            "unit": "ops/sec"
          },
          {
            "name": "scenario_props/props_heavy",
            "value": 3295.7,
            "unit": "ops/sec"
          },
          {
            "name": "scenario_table/table_100",
            "value": 1619.95,
            "unit": "ops/sec"
          },
          {
            "name": "scenario_form/form",
            "value": 19111.53,
            "unit": "ops/sec"
          },
          {
            "name": "scenario_dashboard/dashboard",
            "value": 14341.2,
            "unit": "ops/sec"
          },
          {
            "name": "scenario_blog/blog_50",
            "value": 2099.32,
            "unit": "ops/sec"
          },
          {
            "name": "scenario_ecommerce/ecommerce_48",
            "value": 2110.04,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "aeba28091aaa160890d710b9c5da913257d30cb5",
          "message": "Run benchmarks with summary",
          "timestamp": "2025-12-17T14:46:11Z",
          "tree_id": "7992901fa656fd6366c3121b96f3384cd4d08fa1",
          "url": "https://github.com/davesnx/html_of_jsx/commit/aeba28091aaa160890d710b9c5da913257d30cb5"
        },
        "date": 1765983167130,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial",
            "value": 31045949.8,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 14330.85,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 2041.23,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 1645.93,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 2134.24,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 18414.48,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 14558.13,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 3811.25,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 72648.71,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 3285.45,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 22173583.79,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 6410384.1,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "5c4e0e7ceb6f2f118c32150adbd11e96edc7a220",
          "message": "Remove unused field",
          "timestamp": "2025-12-17T15:51:53Z",
          "tree_id": "6ead52409de09a49ece0d66e0cb3cdb2bce4baec",
          "url": "https://github.com/davesnx/html_of_jsx/commit/5c4e0e7ceb6f2f118c32150adbd11e96edc7a220"
        },
        "date": 1765987103999,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial",
            "value": 30636256.88,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 13838.7,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 2005.57,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 1637.24,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 2090.27,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 18210.8,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 14415.07,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 3806.69,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 71524.75,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 3232.29,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 21504900.57,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 6391537.98,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "6c9c62f483334d26174bdf5076659549f24bc572",
          "message": "Remove unused field",
          "timestamp": "2025-12-17T15:52:58Z",
          "tree_id": "0464ae98a4379dc350fd8c2223a3bc0d26228d37",
          "url": "https://github.com/davesnx/html_of_jsx/commit/6c9c62f483334d26174bdf5076659549f24bc572"
        },
        "date": 1765987180310,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial",
            "value": 30887586.2,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 14069.28,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 2003.65,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 1627.6,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 2095.75,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 18451.69,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 14495.56,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 3710.25,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 71102.9,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 3287.75,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 22033476.67,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 6455333.82,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "dsnxmoreno@gmail.com",
            "name": "David Sancho",
            "username": "davesnx"
          },
          "committer": {
            "email": "noreply@github.com",
            "name": "GitHub",
            "username": "web-flow"
          },
          "distinct": true,
          "id": "37b734524b3a7818a7bd58df0103ffbf0e1aa842",
          "message": "Merge pull request #39 from davesnx/windows-latest-in-ci",
          "timestamp": "2025-12-17T18:15:18+01:00",
          "tree_id": "9819f895566fe6690aab380d1be3fb496c9c698e",
          "url": "https://github.com/davesnx/html_of_jsx/commit/37b734524b3a7818a7bd58df0103ffbf0e1aa842"
        },
        "date": 1765992274783,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial",
            "value": 32966409.79,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 14378.07,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 1993.85,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 1610.32,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 2107.32,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 18651.24,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 15640.78,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 3880.75,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 72942.41,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 3290.66,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 22212261.03,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 7126226.28,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "01bf4e06407c9dbfaa44310b30c15e43a6567d60",
          "message": "Delete guide",
          "timestamp": "2025-12-18T14:05:53Z",
          "tree_id": "de38b2e989182ff438f885cfe4ec58bb0eb48464",
          "url": "https://github.com/davesnx/html_of_jsx/commit/01bf4e06407c9dbfaa44310b30c15e43a6567d60"
        },
        "date": 1766067286315,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial",
            "value": 32360374.27,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 14265.05,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 2037.31,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 1642.48,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 2143.24,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 18865.94,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 15832.11,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 3970.39,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 73642.21,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 3349.73,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 22451151.97,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 7292166.49,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "dsnxmoreno@gmail.com",
            "name": "David Sancho",
            "username": "davesnx"
          },
          "committer": {
            "email": "noreply@github.com",
            "name": "GitHub",
            "username": "web-flow"
          },
          "distinct": true,
          "id": "e3fa4bce6b0eee909ea1a2c6b569f463be429fbf",
          "message": "Merge pull request #40 from davesnx/Implement-polyvariants-as-attributes\n\nImplement polyvariants as attributes",
          "timestamp": "2026-02-23T18:32:09+01:00",
          "tree_id": "86e6d8c0c59c6e347fbf132b9bb2717d3e3bafa7",
          "url": "https://github.com/davesnx/html_of_jsx/commit/e3fa4bce6b0eee909ea1a2c6b569f463be429fbf"
        },
        "date": 1771868571277,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial",
            "value": 31150096.64,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 14525.47,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 1957.02,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 1586.76,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 2093.12,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 18880.62,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 15670.21,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 4007.71,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 73088.41,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 3308.35,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 22219013.6,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 6655067.59,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "89ab09261d97a7bfeb10754358c3875c6b7d3b49",
          "message": "feat: create html_of_jsx.htmx lib",
          "timestamp": "2026-02-24T00:27:28Z",
          "tree_id": "d974654ca04f08bcc3aa580e62f3fbb062dbb934",
          "url": "https://github.com/davesnx/html_of_jsx/commit/89ab09261d97a7bfeb10754358c3875c6b7d3b49"
        },
        "date": 1771893266665,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial",
            "value": 31011107.25,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 14258.62,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 2008.6,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 1616.65,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 2114.9,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 18492.5,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 15319.89,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 3938.07,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 71819.3,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 3272.85,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 22070978.29,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 7038810.56,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "44d47d1ae603ea3f75a201664bab00104ba6f2eb",
          "message": "Prepare 0.0.8",
          "timestamp": "2026-02-24T00:32:20Z",
          "tree_id": "5f74b93c97e32427dc6e78e8d43a484e20ebf56f",
          "url": "https://github.com/davesnx/html_of_jsx/commit/44d47d1ae603ea3f75a201664bab00104ba6f2eb"
        },
        "date": 1771893560170,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial",
            "value": 30693959.38,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 14153.99,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 1989.22,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 1601.62,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 2093.61,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 18558.63,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 15614.2,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 3881.22,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 71528.81,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 3282.74,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 22681401.91,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 7080117.39,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "dsnxmoreno@gmail.com",
            "name": "David Sancho",
            "username": "davesnx"
          },
          "committer": {
            "email": "noreply@github.com",
            "name": "GitHub",
            "username": "web-flow"
          },
          "distinct": true,
          "id": "92d19df93289eda22d90e5a77fe0cc7770122252",
          "message": "Merge pull request #43 from davesnx/docs/odoc-audit-improvements\n\nImprove documentation",
          "timestamp": "2026-03-15T19:17:26+01:00",
          "tree_id": "864550b24f90c2ad0ac2b1b7ade38cacdb1ca0e3",
          "url": "https://github.com/davesnx/html_of_jsx/commit/92d19df93289eda22d90e5a77fe0cc7770122252"
        },
        "date": 1773599089413,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial",
            "value": 30801010.14,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 14101.71,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 2008.4,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 1600.07,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 2113.2,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 18710.02,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 15474.05,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 3904.77,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 73047.37,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 3290.35,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 21694624.36,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 7143956.36,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "8ee97cb076cdd5a4d9356d2fbf4856f5d1aa8cbc",
          "message": "Fix CI and fonts",
          "timestamp": "2026-03-16T19:09:33Z",
          "tree_id": "34f90f36140c55c5fdb54cae9685ec621cb99ca4",
          "url": "https://github.com/davesnx/html_of_jsx/commit/8ee97cb076cdd5a4d9356d2fbf4856f5d1aa8cbc"
        },
        "date": 1773689219082,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial",
            "value": 29615623.45,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 19586.52,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 48940.8,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 28360.69,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 40935.2,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 25428.88,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 9085.25,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 4551.76,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 67779.43,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 4798.51,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 21366062.87,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 6284313.11,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "94b71453830cca30aa8a98f9ab16c26862ece290",
          "message": "Fix docs contents",
          "timestamp": "2026-03-16T20:28:11Z",
          "tree_id": "bf4241103716ed5c045a7cd3a70a015726a0ba96",
          "url": "https://github.com/davesnx/html_of_jsx/commit/94b71453830cca30aa8a98f9ab16c26862ece290"
        },
        "date": 1773693919370,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial",
            "value": 31005498.25,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 19882.16,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 49888.44,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 29023.4,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 41976.02,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 25574.13,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 9319.3,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 4682.75,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 68952.89,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 4880.5,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 21102204.36,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 6449018.58,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "276073d13355ddbeea1f35e456f513968650e7fc",
          "message": "Create dark theme",
          "timestamp": "2026-03-16T22:49:47Z",
          "tree_id": "c0bfbb5e12756f2661797e5188bfb3c7b7bb3300",
          "url": "https://github.com/davesnx/html_of_jsx/commit/276073d13355ddbeea1f35e456f513968650e7fc"
        },
        "date": 1773702436086,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial",
            "value": 30412125,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 19764.22,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 52839.76,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 29614.17,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 42669.8,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 25515.92,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 9298.89,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 4710.67,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 68100.21,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 4852.75,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 21446167.25,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 6263676.2,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "1564cb8ea06bd2c6bc5041eefb58c2bad295e303",
          "message": "Polish links on docs",
          "timestamp": "2026-03-17T01:50:16Z",
          "tree_id": "db6b0a3f76deaad5c8b011f8d00ce4e8c9823748",
          "url": "https://github.com/davesnx/html_of_jsx/commit/1564cb8ea06bd2c6bc5041eefb58c2bad295e303"
        },
        "date": 1773713247891,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial",
            "value": 29601293.55,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 19509.54,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 51858.1,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 28411.48,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 40726.49,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 25337.06,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 9275.83,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 4653.82,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 68547.13,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 4849.07,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 21457761.24,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 6439640.08,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "44ac00365970b712c64465dd54a0d82548bfd4be",
          "message": "Polish links on docs",
          "timestamp": "2026-03-17T01:51:40Z",
          "tree_id": "a94160ac10b6d9e8a87477c7f0091de4f064831e",
          "url": "https://github.com/davesnx/html_of_jsx/commit/44ac00365970b712c64465dd54a0d82548bfd4be"
        },
        "date": 1773713335693,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial",
            "value": 30258421.09,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 19212.25,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 50557.26,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 29337.07,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 42284.73,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 25282.3,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 9136.53,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 4691.19,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 67874.66,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 4833.93,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 21462138.09,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 6319189.25,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "e3569fd8bb814345bc744c2b21e59de038e398ab",
          "message": "More docs",
          "timestamp": "2026-03-17T03:31:21Z",
          "tree_id": "cad1cf4153d76b775cc9ad8c47ca224a96a726a5",
          "url": "https://github.com/davesnx/html_of_jsx/commit/e3569fd8bb814345bc744c2b21e59de038e398ab"
        },
        "date": 1773719336968,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial",
            "value": 31418401.67,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 19800.1,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 50399.23,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 29096.16,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 41252.57,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 25332.03,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 9209.67,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 4602.79,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 68543.87,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 4767.56,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 22036187.32,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 6435231.82,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "dsnxmoreno@gmail.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "dsnxmoreno@gmail.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "00e20ac20a83496b3cff25c074607f3edfaa6f86",
          "message": "Delete old design doc",
          "timestamp": "2026-03-17T12:05:15+01:00",
          "tree_id": "c98093cefd9c863e87cd4e145eea116914cbe645",
          "url": "https://github.com/davesnx/html_of_jsx/commit/00e20ac20a83496b3cff25c074607f3edfaa6f86"
        },
        "date": 1773746549599,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial",
            "value": 30284894.06,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 19684.59,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 50480.63,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 29417.83,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 42637.21,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 25624.37,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 9185.55,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 4693.95,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 68265.97,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 4800.38,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 21626677.03,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 6225916.69,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "b0cfe862ac1ed7679934617cacc0d6ee7892aae8",
          "message": "Add dependencies from docs",
          "timestamp": "2026-03-17T19:01:29Z",
          "tree_id": "c596ccc7509857995778f78ae1c69e7b505ce760",
          "url": "https://github.com/davesnx/html_of_jsx/commit/b0cfe862ac1ed7679934617cacc0d6ee7892aae8"
        },
        "date": 1773775189734,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial",
            "value": 29823888.72,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 19816.29,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 53284.96,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 29594.74,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 42609.74,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 25430.24,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 9229.92,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 4660.49,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 67975.6,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 4816.27,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 21898860.13,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 6374620.25,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "670ddd491be2c4aca4ad445c94dbdbcf9ac0e6c8",
          "message": "Add gh link",
          "timestamp": "2026-03-18T19:53:34Z",
          "tree_id": "8980dc99c60cc3c43ec03f203fb9145b2cacdcc2",
          "url": "https://github.com/davesnx/html_of_jsx/commit/670ddd491be2c4aca4ad445c94dbdbcf9ac0e6c8"
        },
        "date": 1773864710390,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial",
            "value": 30751985.89,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 19513.74,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 51736.12,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 28615.32,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 40884.88,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 24895.24,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 9213.95,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 4690.65,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 67433.68,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 4747.46,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 20881831.58,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 6305288.28,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "3c2c37344d47f1e5fbccf4b84bcd503703d25105",
          "message": "Pin dependencies in ci",
          "timestamp": "2026-03-18T19:56:35Z",
          "tree_id": "57a00a65253489e42eba4d77ac2ea28309db8e30",
          "url": "https://github.com/davesnx/html_of_jsx/commit/3c2c37344d47f1e5fbccf4b84bcd503703d25105"
        },
        "date": 1773865032436,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial",
            "value": 29677132.73,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 19405.29,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 50911.82,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 27988.06,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 40787.17,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 25350.51,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 9182.15,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 4663.52,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 67839.85,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 4774.35,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 21511544.21,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 6415188.47,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "073301584c1821a3163149dd033fc8f9ad6001ba",
          "message": "Format build_site",
          "timestamp": "2026-03-19T18:43:53Z",
          "tree_id": "c47a50b40ef73ac2d90fc7ad08e886208b4e45f7",
          "url": "https://github.com/davesnx/html_of_jsx/commit/073301584c1821a3163149dd033fc8f9ad6001ba"
        },
        "date": 1773946923059,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial",
            "value": 30817860.2,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 19391.84,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 51975.98,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 28466.46,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 40870.75,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 25045.15,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 9258.05,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 4678.8,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 66941.46,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 4814.9,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 21904159.94,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 6219439.34,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "5647a3d5c758b5a4e7ca3b6134b3cfc199800b0e",
          "message": "Improve watch mode and remove md from the repo",
          "timestamp": "2026-03-20T17:35:02Z",
          "tree_id": "ca22ac1d6eaccdcbf9aead1178b5908dafb6755c",
          "url": "https://github.com/davesnx/html_of_jsx/commit/5647a3d5c758b5a4e7ca3b6134b3cfc199800b0e"
        },
        "date": 1774029199924,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial",
            "value": 29946399.73,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 19666.62,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 48824.99,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 26452.67,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 37261.67,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 25031.02,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 9347.4,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 4763.89,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 67557.43,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 4782.32,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 21810290.7,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 6510867.28,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "81d9c58700d0dffa5aaa43265ac725d53eca7a84",
          "message": "Update pins",
          "timestamp": "2026-03-20T19:06:21Z",
          "tree_id": "2cb821d5b4c516a0388bf8a1fb20f3f1a74412a0",
          "url": "https://github.com/davesnx/html_of_jsx/commit/81d9c58700d0dffa5aaa43265ac725d53eca7a84"
        },
        "date": 1774034672402,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial",
            "value": 30193911.7,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 19603.62,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 49600.16,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 28613.41,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 39932.17,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 25226.17,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 9266.42,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 4630.8,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 67584.08,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 4817.94,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 22109783.91,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 6268073.37,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "8cbdb2358543a70b14e90ff82deee66fa05e0b2c",
          "message": "Fix header flex",
          "timestamp": "2026-03-20T20:01:18Z",
          "tree_id": "6756f8d0f27c523830b3c7dce84c8dafc6c39349",
          "url": "https://github.com/davesnx/html_of_jsx/commit/8cbdb2358543a70b14e90ff82deee66fa05e0b2c"
        },
        "date": 1774037977788,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial",
            "value": 31112052.91,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 19521.11,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 52048.49,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 28941.43,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 41122.18,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 25351.58,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 9306.75,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 4667.37,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 67944.28,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 4852.17,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 21043989.84,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 6247157.41,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "1285d17aeb9d7b293c96a0a2c8de2bad109e5109",
          "message": "Fix windows ci, by avoiding pinning",
          "timestamp": "2026-03-20T20:27:19Z",
          "tree_id": "cee52fa8831ffc69365055fda18e2a57807c3d98",
          "url": "https://github.com/davesnx/html_of_jsx/commit/1285d17aeb9d7b293c96a0a2c8de2bad109e5109"
        },
        "date": 1774039524160,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial",
            "value": 30713478.59,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 19360.62,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 51996.9,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 28117.57,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 41579.31,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 24662.05,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 9140.71,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 4486.2,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 64466.31,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 4767.19,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 20911681.61,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 6257673.16,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "9bd5b77ca2acfdacef73e8f4f32bf5a13b776c30",
          "message": "Implement JSX.pp",
          "timestamp": "2026-04-13T10:37:07Z",
          "tree_id": "52880fe87a6c43defc5cfd6d0aeb22f461124a0b",
          "url": "https://github.com/davesnx/html_of_jsx/commit/9bd5b77ca2acfdacef73e8f4f32bf5a13b776c30"
        },
        "date": 1776077956780,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial",
            "value": 30678515.03,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 19467.31,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 53878.9,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 30322.34,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 42480.34,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 25055.91,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 9171.73,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 4676.38,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 66427.39,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 4714.6,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 21352437.01,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 6510390.15,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "db73ecf18bcfd356ac72344159c8e193ca249318",
          "message": "Prepare 0.0.9",
          "timestamp": "2026-04-13T10:38:19Z",
          "tree_id": "e3e5414c6a39762d19cf7f886a46a254dc649f98",
          "url": "https://github.com/davesnx/html_of_jsx/commit/db73ecf18bcfd356ac72344159c8e193ca249318"
        },
        "date": 1776078010901,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial",
            "value": 31059885.46,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 20176.69,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 51663.98,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 30163.43,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 43181.05,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 25582,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 9187.11,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 4628.68,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 67454.58,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 4716.74,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 21076908.98,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 6517676.25,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "13345d5e38d76b8ac01061245e4b964262301817",
          "message": "Fix data attributes",
          "timestamp": "2026-04-13T11:02:28Z",
          "tree_id": "e601d4941137af2f8e316f7564621bf6dfe86495",
          "url": "https://github.com/davesnx/html_of_jsx/commit/13345d5e38d76b8ac01061245e4b964262301817"
        },
        "date": 1776079254807,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial",
            "value": 31233018.15,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 19752.93,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 45473.08,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 27144.27,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 38636.03,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 24839.85,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 9002.92,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 4640.48,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 68210.2,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 4764.77,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 21562528.54,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 6384460.31,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "a2b1b8456df05abff743df6d14b5f0514f90d31b",
          "message": "Update actions to latest in ci",
          "timestamp": "2026-04-13T11:11:15Z",
          "tree_id": "4043a3b241a572b453d6004d3865488748cc76c9",
          "url": "https://github.com/davesnx/html_of_jsx/commit/a2b1b8456df05abff743df6d14b5f0514f90d31b"
        },
        "date": 1776079979704,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial",
            "value": 30550331.09,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 19852.79,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 49932.3,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 28194.39,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 38736.54,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 24918.68,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 9418.9,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 4872.55,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 67970.43,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 4850.75,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 22992830.83,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 6409875.67,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "a9258e5a811ff0dd459f239aacf01b2db1683a89",
          "message": "Fix links for README and docs",
          "timestamp": "2026-04-13T11:31:38Z",
          "tree_id": "2d274af6155f5d89e4c5e0ddcf734448eabff333",
          "url": "https://github.com/davesnx/html_of_jsx/commit/a9258e5a811ff0dd459f239aacf01b2db1683a89"
        },
        "date": 1776081002206,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial",
            "value": 30966610.2,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 18842.03,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 52461.16,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 28833.72,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 41401.48,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 24606.9,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 9100.15,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 4625,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 67256.04,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 4684.24,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 21007374.66,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 6492431.57,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "d3297551fea3adc2f6fec4ada0b4c8e756988c6d",
          "message": "Does this fix the ci in windows?",
          "timestamp": "2026-04-13T12:36:27Z",
          "tree_id": "515f98aadad4b2bcefa5d2ab08dc33289824393f",
          "url": "https://github.com/davesnx/html_of_jsx/commit/d3297551fea3adc2f6fec4ada0b4c8e756988c6d"
        },
        "date": 1776084880536,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial",
            "value": 31502567.2,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 19702.64,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 54302.79,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 30391.69,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 43377.07,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 25289.58,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 9342.75,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 4679.01,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 67873.01,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 4654,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 21500345.81,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 6478635.48,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "8b4f2bfb3347111758f66b043cd056859b31491c",
          "message": "fix(demo): disable demo executable on Windows (tiny_httpd is Unix-only)",
          "timestamp": "2026-04-13T12:50:50Z",
          "tree_id": "55c0fda8b94d7d7c498e1ba222e84811c9f34f8b",
          "url": "https://github.com/davesnx/html_of_jsx/commit/8b4f2bfb3347111758f66b043cd056859b31491c"
        },
        "date": 1776085742514,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial",
            "value": 31077373.05,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 19489.02,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 54130.03,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 29806.19,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 42647.88,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 25339.19,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 9297,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 4624.47,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 67409.77,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 4713.14,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 21420304,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 6442490.85,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "0eda82f8cdb525156721cf56600a4f24e8ad8e8b",
          "message": "Pin on release CI",
          "timestamp": "2026-04-13T15:08:15Z",
          "tree_id": "6862cd3a531df412a763f11e0d8542c2fd753ae4",
          "url": "https://github.com/davesnx/html_of_jsx/commit/0eda82f8cdb525156721cf56600a4f24e8ad8e8b"
        },
        "date": 1776095044601,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial",
            "value": 33056795.06,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 19538.72,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 52984.67,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 29436.27,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 43622.69,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 25327.59,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 9256.3,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 4624.87,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 67699.5,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 4711.76,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 21936040.14,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 6520764.5,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "e92f6dd9c4cf2aea8257c1b6605b28a81aeabeed",
          "message": "Fix CI that uploads artifacts",
          "timestamp": "2026-04-14T08:44:16Z",
          "tree_id": "3946131d945474b42c7977f24fa2ec2348ba405b",
          "url": "https://github.com/davesnx/html_of_jsx/commit/e92f6dd9c4cf2aea8257c1b6605b28a81aeabeed"
        },
        "date": 1776157349052,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial",
            "value": 33550891.85,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 19564.7,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 53919.37,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 30286.51,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 42436.92,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 25384.6,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 9180.11,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 4573.12,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 66805.85,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 4699.43,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 22416380.52,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 6504959.66,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "63c0bd2d9be32ce1a767c4f5e538f9dd58fbe585",
          "message": "Format stuff",
          "timestamp": "2026-04-30T15:17:33Z",
          "tree_id": "f0128c369bbf37806a8d2ab534e5b020c3030839",
          "url": "https://github.com/davesnx/html_of_jsx/commit/63c0bd2d9be32ce1a767c4f5e538f9dd58fbe585"
        },
        "date": 1777563585810,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial",
            "value": 29379004.47,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 19897.67,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 49968.43,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 28028.75,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 40278.48,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 25151.38,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 9458.46,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 4842.97,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 67692.98,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 4843.57,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 20700901.41,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 6433026.21,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "d443de0b8521abdb7714e0b3e5dffe22fb8729a3",
          "message": "Update to Dune 3.24",
          "timestamp": "2026-08-04T14:58:55Z",
          "tree_id": "772912613da5eaec84bfd6f5da6b1001d61a645e",
          "url": "https://github.com/davesnx/html_of_jsx/commit/d443de0b8521abdb7714e0b3e5dffe22fb8729a3"
        },
        "date": 1785856970163,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial (static)",
            "value": 264245895.24,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 39093.57,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 5658.04,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 4244.28,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows, prebuilt)",
            "value": 458728489.04,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 3956.95,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 34730.74,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 7964.36,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 5568.51,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 77196.97,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 4534.56,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 21974680.06,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 6523042.11,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "d443de0b8521abdb7714e0b3e5dffe22fb8729a3",
          "message": "Update to Dune 3.24",
          "timestamp": "2026-08-04T14:58:55Z",
          "tree_id": "772912613da5eaec84bfd6f5da6b1001d61a645e",
          "url": "https://github.com/davesnx/html_of_jsx/commit/d443de0b8521abdb7714e0b3e5dffe22fb8729a3"
        },
        "date": 1785858898863,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial (static)",
            "value": 354770406.74,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 40680.75,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 5777.31,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 4442.83,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows, prebuilt)",
            "value": 562847316.45,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 4066.33,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 35439.88,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 8681.62,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 6076.95,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 81305.4,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 4801.5,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 24988957.89,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 7572665.71,
            "unit": "ops/sec"
          }
        ]
      }
    ],
    "html_of_jsx Benchmarks v2": [
      {
        "commit": {
          "author": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "fafd181b3950c71f91a3207e23a437d4117b4bc5",
          "message": "Reset benchmark baseline after measurement change",
          "timestamp": "2026-08-04T17:53:59Z",
          "tree_id": "d2e5f5b46ca7918cd3241f957d5a64acfd3e8bec",
          "url": "https://github.com/davesnx/html_of_jsx/commit/fafd181b3950c71f91a3207e23a437d4117b4bc5"
        },
        "date": 1785867479473,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial (static)",
            "value": 287674051.63,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 38985.59,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 5419.93,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 4241.29,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows, prebuilt)",
            "value": 461504236.1,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 3906.08,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 34718.86,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 7895.87,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 5534.17,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 77226.02,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 4533.91,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 21971965.91,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 6508842.6,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "3e23949ad27cc497cbc08478a4b365b377bbf99e",
          "message": "Run benchmarks on stable CI entry",
          "timestamp": "2026-08-05T11:13:59Z",
          "tree_id": "9ccdff4ed2029de424cf492976236d7802b8baad",
          "url": "https://github.com/davesnx/html_of_jsx/commit/3e23949ad27cc497cbc08478a4b365b377bbf99e"
        },
        "date": 1785930004546,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial (static)",
            "value": 616770730.46,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 78492.25,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 11353,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 8603.4,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows, prebuilt)",
            "value": 1698408423.09,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 7852.62,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 69050.52,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 15918.07,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 11419.21,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 153561.93,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 9019.57,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 46089242.4,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 13599645.79,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "dsnxmoreno@gmail.com",
            "name": "David Sancho",
            "username": "davesnx"
          },
          "committer": {
            "email": "noreply@github.com",
            "name": "GitHub",
            "username": "web-flow"
          },
          "distinct": true,
          "id": "3f61c8c2fb2bc70823e37ceae9af542aa493ffd0",
          "message": "Merge pull request #44 from davesnx/remove-pretty-expressive\n\nRemove pretty_expressive dependency",
          "timestamp": "2026-08-06T12:34:12+02:00",
          "tree_id": "8c2631da0272ba0e26e12202ae76b13cb21ce648",
          "url": "https://github.com/davesnx/html_of_jsx/commit/3f61c8c2fb2bc70823e37ceae9af542aa493ffd0"
        },
        "date": 1786014110555,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial (static)",
            "value": 327318251.24,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 36959.19,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 5353.66,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 4029.46,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows, prebuilt)",
            "value": 456514893.14,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 3790.62,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 32872.55,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 7755.86,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 5368.97,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 75396.21,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 4327.78,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 19356046.07,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 6049491.03,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "c0f749a432f9d4a7802065b561b2723b65b8f4eb",
          "message": "Hide PPX implementation docs",
          "timestamp": "2026-08-17T09:31:11Z",
          "tree_id": "44d9393ca14e3d1fb54f699d79ec61c322b611e0",
          "url": "https://github.com/davesnx/html_of_jsx/commit/c0f749a432f9d4a7802065b561b2723b65b8f4eb"
        },
        "date": 1786960696558,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial (static)",
            "value": 244274485.26,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 37192.15,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 5270.2,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 4077.93,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows, prebuilt)",
            "value": 401069990.16,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 3858.56,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 33016.4,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 7758.65,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 5482.55,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 75494.87,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 4313.06,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 19662367.24,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 6149673.03,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "f3039e22b236994e532be8dab1fd58cbd631828a",
          "message": "Remove unused code body border token",
          "timestamp": "2026-08-17T09:33:51Z",
          "tree_id": "675c5b4771616a09716fcc4812ba84501ed550f3",
          "url": "https://github.com/davesnx/html_of_jsx/commit/f3039e22b236994e532be8dab1fd58cbd631828a"
        },
        "date": 1786960934084,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial (static)",
            "value": 391816341.64,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 36721.86,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 5394.32,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 3989.86,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows, prebuilt)",
            "value": 401668873.49,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 3809.25,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 33011.86,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 7663.69,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 5411.59,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 74159.14,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 4289.3,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 20047691.85,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 6040958.04,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "dsnxmoreno@gmail.com",
            "name": "David Sancho",
            "username": "davesnx"
          },
          "committer": {
            "email": "noreply@github.com",
            "name": "GitHub",
            "username": "web-flow"
          },
          "distinct": true,
          "id": "1240acfb1c0c5a00b6adb710520179b900352fff",
          "message": "Merge pull request #45 from davesnx/dune-release-action-v0.4.0\n\nUpdate dune-release-action to v0.4.0",
          "timestamp": "2026-09-17T02:35:46+02:00",
          "tree_id": "7541ce4bde8598d947f4775bac6174f146232e9d",
          "url": "https://github.com/davesnx/html_of_jsx/commit/1240acfb1c0c5a00b6adb710520179b900352fff"
        },
        "date": 1789606726024,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial (static)",
            "value": 424166035.19,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 51157.29,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 7606.61,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 5830.93,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows, prebuilt)",
            "value": 637827869.77,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 5315.9,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 44265.49,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 11590.34,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 8246.35,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 108824.6,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 6327.94,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 30707766.31,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 9364355.41,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "dsnxmoreno@gmail.com",
            "name": "David Sancho",
            "username": "davesnx"
          },
          "committer": {
            "email": "noreply@github.com",
            "name": "GitHub",
            "username": "web-flow"
          },
          "distinct": true,
          "id": "d00026c94a9a8f4c8cca696cd0d8939f0e6f3c2b",
          "message": "Merge pull request #46 from davesnx/fix/optional-attrs-with-dynamic\n\nKeep optional attributes when an element also has dynamic ones",
          "timestamp": "2026-09-17T02:58:54+02:00",
          "tree_id": "b4d476280c0db98b95d15d6e3218b5ed5934bbfd",
          "url": "https://github.com/davesnx/html_of_jsx/commit/d00026c94a9a8f4c8cca696cd0d8939f0e6f3c2b"
        },
        "date": 1789608363734,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial (static)",
            "value": 1042420486.9,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 73217.64,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 10835.17,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 8219.17,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows, prebuilt)",
            "value": 2171904905.68,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 7803.27,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 66375.68,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 15658.29,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 11205.27,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 146720.47,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 8685.38,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 41010025.14,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 11896755.66,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "dsnxmoreno@gmail.com",
            "name": "David Sancho",
            "username": "davesnx"
          },
          "committer": {
            "email": "noreply@github.com",
            "name": "GitHub",
            "username": "web-flow"
          },
          "distinct": true,
          "id": "0c900cdc30dd2364265c2359880b1488e7d8342c",
          "message": "Merge pull request #47 from davesnx/perf/write-int\n\nWrite integers as digits into the render buffer",
          "timestamp": "2026-09-17T03:49:41+02:00",
          "tree_id": "d1adc949ff7d40fb64455f3b09b34e8a04d49131",
          "url": "https://github.com/davesnx/html_of_jsx/commit/0c900cdc30dd2364265c2359880b1488e7d8342c"
        },
        "date": 1789611286342,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial (static)",
            "value": 243583808.99,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 39949.17,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 6029.64,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 4577.98,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows, prebuilt)",
            "value": 458676760.97,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 3950.58,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 35563.15,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 7712.72,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 5563.78,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 88150.45,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 4589.76,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 22289540.8,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 6803651.91,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "dsnxmoreno@gmail.com",
            "name": "David Sancho",
            "username": "davesnx"
          },
          "committer": {
            "email": "noreply@github.com",
            "name": "GitHub",
            "username": "web-flow"
          },
          "distinct": true,
          "id": "c5548b1deae2fe4776775ec96199ccd8cce19c9d",
          "message": "Merge pull request #49 from davesnx/perf/writer-closures\n\nCompile elements to writer closures that write into the parent buffer",
          "timestamp": "2026-09-17T04:07:59+02:00",
          "tree_id": "947c3e3e918ec6f4e5b84a80e32df5e5f858a2c0",
          "url": "https://github.com/davesnx/html_of_jsx/commit/c5548b1deae2fe4776775ec96199ccd8cce19c9d"
        },
        "date": 1789612097940,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial (static)",
            "value": 263939788.34,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 44017.12,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 7938.46,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 4846.91,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows, prebuilt writer)",
            "value": 6804.92,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 4592.49,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 47114.38,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 20528.23,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 5892.47,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 123295.87,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 5882.64,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 22544770.86,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 7092405.84,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "dsnxmoreno@gmail.com",
            "name": "David Sancho",
            "username": "davesnx"
          },
          "committer": {
            "email": "noreply@github.com",
            "name": "GitHub",
            "username": "web-flow"
          },
          "distinct": true,
          "id": "2f7052f56e59197499ce61a33a6f78e25d633f34",
          "message": "Merge pull request #51 from davesnx/ci/benchmark-alert-threshold\n\nRaise the CI benchmark alert threshold to 500%",
          "timestamp": "2026-09-17T04:37:11+02:00",
          "tree_id": "a1b72559e757247415325c7dd26c439b77fb652a",
          "url": "https://github.com/davesnx/html_of_jsx/commit/2f7052f56e59197499ce61a33a6f78e25d633f34"
        },
        "date": 1789613857422,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial (static)",
            "value": 385539875.18,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 48167.47,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 8545.26,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 5193.76,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows, prebuilt writer)",
            "value": 7298.78,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 4826.2,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 51639.81,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 21396.65,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 6079.34,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 136422.89,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 6338.54,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 28875509.53,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 8049574.51,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "727dc29ce44d5ecdb480bc1cc3c0e40b341d9eb0",
          "message": "Set DUNE_ROOT from the Makefile so nested worktrees build",
          "timestamp": "2026-09-17T10:51:59Z",
          "tree_id": "2c3331ded1909e0e0127816af5466affd44b6a0d",
          "url": "https://github.com/davesnx/html_of_jsx/commit/727dc29ce44d5ecdb480bc1cc3c0e40b341d9eb0"
        },
        "date": 1789643595836,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial (static)",
            "value": 453804335.23,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 52993.16,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 9291.6,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 6309.01,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows, prebuilt writer)",
            "value": 8379.77,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 5899.56,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 59331.92,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 26872.14,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 7706.68,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 153415.83,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 7557.85,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 28894760.95,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 8195139.47,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "09e4ee5a782b1b2aa61e0f48c59d9eb661a01fa3",
          "message": "Pass --root . to dune commands in the Makefile",
          "timestamp": "2026-09-17T10:56:09Z",
          "tree_id": "c2ce976e2ccaab4f84489c6b6192802111bfc115",
          "url": "https://github.com/davesnx/html_of_jsx/commit/09e4ee5a782b1b2aa61e0f48c59d9eb661a01fa3"
        },
        "date": 1789643857866,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial (static)",
            "value": 214626618.18,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 44456.74,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 8152.23,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 4846.11,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows, prebuilt writer)",
            "value": 6820.11,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 4681.06,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 47773.6,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 20348.6,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 5952.31,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 124422.91,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 5796.6,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 23624043.77,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 7110053.89,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "dsnxmoreno@gmail.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "dsnxmoreno@gmail.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "ae43f869a1163ea3ee3d2ff50215cad43108d774",
          "message": "Fix documentation snippets",
          "timestamp": "2026-10-06T12:42:42+02:00",
          "tree_id": "a2dae90750a340fee0dea1d84034b80a885fa3fe",
          "url": "https://github.com/davesnx/html_of_jsx/commit/ae43f869a1163ea3ee3d2ff50215cad43108d774"
        },
        "date": 1791285795589,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial (static)",
            "value": 243781368.42,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 43996.76,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 8073.66,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 4795.09,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows, prebuilt writer)",
            "value": 6709.99,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 4634.99,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 46977.38,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 20205.86,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 5926.14,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 122793.93,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 5793.36,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 23563758.14,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 6653178.1,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "dsnxmoreno@gmail.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "dsnxmoreno@gmail.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "9d077b597fd73d1d93ad1f2153975132fdca68a3",
          "message": "Sync docs/index.mld with README",
          "timestamp": "2026-10-06T13:07:46+02:00",
          "tree_id": "6283c062173c366d675d17101e76c7083346e634",
          "url": "https://github.com/davesnx/html_of_jsx/commit/9d077b597fd73d1d93ad1f2153975132fdca68a3"
        },
        "date": 1791286106834,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial (static)",
            "value": 254202839.36,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 42103.56,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 8124.98,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 4808.03,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows, prebuilt writer)",
            "value": 6763.55,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 4614.43,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 46828.25,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 20356.8,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 5874.27,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 122860.45,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 5831.6,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 22987742.48,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 6695748.95,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "dsnxmoreno@gmail.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "dsnxmoreno@gmail.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "d32adcc070d572acc0d6653f7060f12b00c8c209",
          "message": "Redesign docs site with Oxide-inspired palette and Cal Sans\n\n- Replace the brown/sand palette with cool neutrals and a green accent\n  taken from oxide.computer, in both light and dark themes\n- Use Cal Sans (sharp, SHRP=100) for headings and Cal Sans Text for body;\n  keep IBM Plex Mono for code and labels; drop unused Spline Sans\n- Swap gruvbox code themes for matching Oxide-palette themes\n- Remove breadcrumbs and the animated logo brackets\n- Align the version chip height with the other header controls\n- Mark *.woff2 as binary so `* text eol=lf` does not corrupt fonts",
          "timestamp": "2026-10-06T13:29:44+02:00",
          "tree_id": "edccb17215a8fcdcd7c2dff10573e76d6256d269",
          "url": "https://github.com/davesnx/html_of_jsx/commit/d32adcc070d572acc0d6653f7060f12b00c8c209"
        },
        "date": 1791287422141,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial (static)",
            "value": 519556012.81,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 80361.1,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 14236.6,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 8963.03,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows, prebuilt writer)",
            "value": 11798.1,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 8929.1,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 87011.61,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 39149.82,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 11549.34,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 231330.36,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 11427.9,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 46809509.32,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 13629565.32,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "dsnxmoreno@gmail.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "dsnxmoreno@gmail.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "215fd1aa16d1db86985e8f1437ad24605bda9d3b",
          "message": "Add empty interface to ppx module to drop odoc hidden constructor warning",
          "timestamp": "2026-10-06T16:50:57+02:00",
          "tree_id": "f591095f7b328d7fe4bf1781579e28168063341e",
          "url": "https://github.com/davesnx/html_of_jsx/commit/215fd1aa16d1db86985e8f1437ad24605bda9d3b"
        },
        "date": 1791299513263,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial (static)",
            "value": 575302976.72,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 56829.57,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 10193.05,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 6373.11,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows, prebuilt writer)",
            "value": 8545.49,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 6081.51,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 60001.16,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 26578.88,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 7819.35,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 154602.99,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 7581.64,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 30584555.14,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 8225971.6,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "dsnxmoreno@gmail.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "dsnxmoreno@gmail.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "8dc2c151b27615b24a1ad11fd5d327ecb2c95730",
          "message": "Rename ppx library module to avoid case clash with ppx guide page",
          "timestamp": "2026-10-06T16:50:22+02:00",
          "tree_id": "849278cf0ba41627155ac4709f569f0b8efbc374",
          "url": "https://github.com/davesnx/html_of_jsx/commit/8dc2c151b27615b24a1ad11fd5d327ecb2c95730"
        },
        "date": 1791299552560,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial (static)",
            "value": 202736199.74,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 44630.27,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 7956.78,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 5053.49,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows, prebuilt writer)",
            "value": 6725.22,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 4768.72,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 46782.52,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 20918.67,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 6092.6,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 121689.12,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 5900.18,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 22354656.25,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 6490307.58,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "dsnxmoreno@gmail.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "dsnxmoreno@gmail.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "ca7751ea7e1976b54158f67ed4ceeceaedd70e20",
          "message": "Change some snippets to be shorter",
          "timestamp": "2026-10-06T17:22:31+02:00",
          "tree_id": "e8a4230d1a7e7b24b7ac1b2760297f7e8e1da98b",
          "url": "https://github.com/davesnx/html_of_jsx/commit/ca7751ea7e1976b54158f67ed4ceeceaedd70e20"
        },
        "date": 1791301399676,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial (static)",
            "value": 302453606,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 57524.32,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 10045.7,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 6399.42,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows, prebuilt writer)",
            "value": 8600.99,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 6133.81,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 60021.48,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 26826.67,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 7840,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 156248.86,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 7659.2,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 30494049.26,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 8456263.88,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "dsnxmoreno@gmail.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "dsnxmoreno@gmail.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "b82ca5fc67b6eb52d00a5ec0f60eba7a63d6728a",
          "message": "Rename ppx docs page to Preprocessing flags",
          "timestamp": "2026-10-06T17:22:02+02:00",
          "tree_id": "59b64b894d7dbee453f4a8c54aaae2f53f95bf4a",
          "url": "https://github.com/davesnx/html_of_jsx/commit/b82ca5fc67b6eb52d00a5ec0f60eba7a63d6728a"
        },
        "date": 1791301548171,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial (static)",
            "value": 234471371.91,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 44951.54,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 7991.18,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 5029.25,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows, prebuilt writer)",
            "value": 6721.48,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 4810.78,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 46270.9,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 20955.13,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 6091.53,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 120741.61,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 5932.7,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 24069489.94,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 6525300.84,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "dsnxmoreno@gmail.com",
            "name": "David Sancho",
            "username": "davesnx"
          },
          "committer": {
            "email": "noreply@github.com",
            "name": "GitHub",
            "username": "web-flow"
          },
          "distinct": true,
          "id": "a099cfed41614c53547387e5b36c558efa9bec6f",
          "message": "Merge pull request #53 from davesnx/ci/drop-duplicate-bench\n\nRun benchmarks once in CI",
          "timestamp": "2026-10-19T14:56:08+02:00",
          "tree_id": "a4d0302ae3a961c7f01e101ff035f1abba9e5772",
          "url": "https://github.com/davesnx/html_of_jsx/commit/a099cfed41614c53547387e5b36c558efa9bec6f"
        },
        "date": 1792415492862,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial (static)",
            "value": 352120739.65,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 55831.47,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 9714.32,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 6021.99,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows, prebuilt writer)",
            "value": 8351.98,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 5622.96,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 58772.19,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 25977.68,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 7506.42,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 153660.99,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 7651.59,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 33789008.22,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 9568826.23,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "dsnxmoreno@gmail.com",
            "name": "David Sancho",
            "username": "davesnx"
          },
          "committer": {
            "email": "noreply@github.com",
            "name": "GitHub",
            "username": "web-flow"
          },
          "distinct": true,
          "id": "2cd7c30b8e453484971f48b3ac15aa54f16de7fa",
          "message": "Merge pull request #52 from davesnx/gh-ci-action\n\nCache the opam switch and dune cache in CI with gh-ci-action",
          "timestamp": "2026-10-19T20:22:59+02:00",
          "tree_id": "075610247838952a4fe54a82246d399769bc68fc",
          "url": "https://github.com/davesnx/html_of_jsx/commit/2cd7c30b8e453484971f48b3ac15aa54f16de7fa"
        },
        "date": 1792435135107,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial (static)",
            "value": 347712137.99,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 48775.98,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 8589.91,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 5230.63,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows, prebuilt writer)",
            "value": 7296.93,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 4881.78,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 52011.58,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 21312.24,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 6344.99,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 138670.85,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 6480.56,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 29030965.01,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 8203969.47,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "dsnxmoreno@gmail.com",
            "name": "David Sancho",
            "username": "davesnx"
          },
          "committer": {
            "email": "noreply@github.com",
            "name": "GitHub",
            "username": "web-flow"
          },
          "distinct": true,
          "id": "9492fab6df33ed5a106f80b48a5a21fc42189c61",
          "message": "Use gh-ci-action v1.1.0 and save the dune cache only on success (#54)",
          "timestamp": "2026-10-21T12:42:46+02:00",
          "tree_id": "a5501dd95e7c5d372e2052847a21788e3f571925",
          "url": "https://github.com/davesnx/html_of_jsx/commit/9492fab6df33ed5a106f80b48a5a21fc42189c61"
        },
        "date": 1792579918470,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial (static)",
            "value": 264330001.61,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 42743.07,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 7991.75,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 4815.79,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows, prebuilt writer)",
            "value": 6734.55,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 4603.58,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 46452.25,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 19974.95,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 5800.49,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 121661.78,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 5727.39,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 23979684.66,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 6868786.62,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "david.sancho@ahrefs.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "ab7593d8572ae9193f9670a82a7a26f969c5d006",
          "message": "Prepare 0.1.1",
          "timestamp": "2026-10-21T14:47:44Z",
          "tree_id": "79bf894947c51ae34f69d4b075678283c114ece6",
          "url": "https://github.com/davesnx/html_of_jsx/commit/ab7593d8572ae9193f9670a82a7a26f969c5d006"
        },
        "date": 1792594573547,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial (static)",
            "value": 378087398.82,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 66679.58,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 12033.29,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 7341.67,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows, prebuilt writer)",
            "value": 9896.74,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 7351.26,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 69627.76,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 32427.26,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 9210.27,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 178294.09,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 9499.79,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 41388441.5,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 10691981.56,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "dsnxmoreno@gmail.com",
            "name": "David Sancho",
            "username": "davesnx"
          },
          "committer": {
            "email": "noreply@github.com",
            "name": "GitHub",
            "username": "web-flow"
          },
          "distinct": true,
          "id": "5f7fa7f4f109a1064e1dac7bc4011132042ca74f",
          "message": "Fix some ppx bugs (#57)",
          "timestamp": "2026-10-22T13:20:11+02:00",
          "tree_id": "b2e69525a15c27cf55ca65e3dcc05cebb30d09b3",
          "url": "https://github.com/davesnx/html_of_jsx/commit/5f7fa7f4f109a1064e1dac7bc4011132042ca74f"
        },
        "date": 1792668538051,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial (static)",
            "value": 268983784,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 43512.13,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 8051.77,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 4781.81,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows, prebuilt writer)",
            "value": 6644.77,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 5175.13,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 47410.38,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 20182.85,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 5904.29,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 122644.26,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 5808.28,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 22387571.4,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 6906966.16,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "dsnxmoreno@gmail.com",
            "name": "David Sancho",
            "username": "davesnx"
          },
          "committer": {
            "email": "noreply@github.com",
            "name": "GitHub",
            "username": "web-flow"
          },
          "distinct": true,
          "id": "2b613876634f31aac0c47e5bda06b16ab983b515",
          "message": "Use gh-ci-action v1.2.0 (#58)",
          "timestamp": "2026-10-22T15:34:46+02:00",
          "tree_id": "86515abba085690f39359f3226062affd9cdaa9a",
          "url": "https://github.com/davesnx/html_of_jsx/commit/2b613876634f31aac0c47e5bda06b16ab983b515"
        },
        "date": 1792677226702,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial (static)",
            "value": 287658147.95,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 42452.73,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 7821.4,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 4644.66,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows, prebuilt writer)",
            "value": 6485.82,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 5010.81,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 46092.95,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 19397.68,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 5728.37,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 120815.8,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 5698.32,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 21873580.68,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 6814022.8,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "dsnxmoreno@gmail.com",
            "name": "David Sancho",
            "username": "davesnx"
          },
          "committer": {
            "email": "noreply@github.com",
            "name": "GitHub",
            "username": "web-flow"
          },
          "distinct": true,
          "id": "20d34a26766e2df6ba4e10ef92b4d8c4edc3c14e",
          "message": "Support mlx JSX fragments and children spread (#59)",
          "timestamp": "2026-11-03T12:01:55+01:00",
          "tree_id": "a31fb568efb5bf73ecc475c0125023aa446e4189",
          "url": "https://github.com/davesnx/html_of_jsx/commit/20d34a26766e2df6ba4e10ef92b4d8c4edc3c14e"
        },
        "date": 1793704769572,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial (static)",
            "value": 264107520.78,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 42492.39,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 8008.67,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 4739.79,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows, prebuilt writer)",
            "value": 6646.25,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 5098.95,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 46720.61,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 19790.01,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 5797.37,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 121591.86,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 5756.79,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 22256844.67,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 6823963.35,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "dsnxmoreno@gmail.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "committer": {
            "email": "dsnxmoreno@gmail.com",
            "name": "David Sancho Moreno",
            "username": "davesnx"
          },
          "distinct": true,
          "id": "68c43fd71682b443d3c08e003d44a7e63cbfe0e9",
          "message": "Merge branch 'main' of github.com:davesnx/html_of_jsx\n\n* 'main' of github.com:davesnx/html_of_jsx:\n  Bump dune-release-action to v0.6.0 (#60)\n  Release mlx fragment support as 0.1.2\n  Support mlx JSX fragments and children spread (#59)\n  Use gh-ci-action v1.2.0 (#58)\n  Release the PPX and runtime fixes as 0.1.1\n  Fix some ppx bugs (#57)\n  Prepare 0.1.1\n  Keep the doctype on <html> with dynamic attributes or children (#55)",
          "timestamp": "2026-11-10T13:31:50Z",
          "tree_id": "6c25d6b3699029a1165797a364800deee4080d98",
          "url": "https://github.com/davesnx/html_of_jsx/commit/68c43fd71682b443d3c08e003d44a7e63cbfe0e9"
        },
        "date": 1794318126658,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial (static)",
            "value": 433185184.34,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 46869.14,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 8526.59,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 5060.39,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows, prebuilt writer)",
            "value": 7068.62,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 5417.25,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 51071.21,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 21222.68,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 5968.29,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 133793.29,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 6348.91,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 28059853.27,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 7837079.45,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "dsnxmoreno@gmail.com",
            "name": "David Sancho",
            "username": "davesnx"
          },
          "committer": {
            "email": "noreply@github.com",
            "name": "GitHub",
            "username": "web-flow"
          },
          "distinct": true,
          "id": "8b9d829cefde7405722684ab1b796ce12bfae85f",
          "message": "Remove code comments (#65)",
          "timestamp": "2026-11-25T13:23:53+01:00",
          "tree_id": "6b317118077b84eca82734a020e804e9a55ac149",
          "url": "https://github.com/davesnx/html_of_jsx/commit/8b9d829cefde7405722684ab1b796ce12bfae85f"
        },
        "date": 1795610463331,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial (static)",
            "value": 348133719.55,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 42123.74,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 7705.29,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 4607.43,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows, prebuilt writer)",
            "value": 6373.94,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 5096.61,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 45124.49,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 20222.71,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 5770.68,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 116598.99,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 5852.08,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 22485108.88,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 6621180.17,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "dsnxmoreno@gmail.com",
            "name": "David Sancho",
            "username": "davesnx"
          },
          "committer": {
            "email": "noreply@github.com",
            "name": "GitHub",
            "username": "web-flow"
          },
          "distinct": true,
          "id": "a0bcc19880f33f9f35524421018ed1f0da9bfbd6",
          "message": "Reuse render buffers and merge JSX writes in the PPX (#72)\n\nReuse a bounded render buffer, estimate capacity for repeated large renders, and scan clean text in native OCaml. Coalesce generated writes and pre-escape literal alternatives while preserving eager evaluation and explicit collection and writer calls.",
          "timestamp": "2026-12-16T15:22:32+01:00",
          "tree_id": "b6cf16eca85c7dde65bdc21d318b4cd9c434929b",
          "url": "https://github.com/davesnx/html_of_jsx/commit/a0bcc19880f33f9f35524421018ed1f0da9bfbd6"
        },
        "date": 1797431589058,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial (static)",
            "value": 603643676.78,
            "unit": "ops/sec"
          },
          {
            "name": "Formatted text",
            "value": 12051021.16,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 111212.32,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 27810.04,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 11001.4,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows, prebuilt writer)",
            "value": 19445.32,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 9628.59,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 110576.71,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 29155.89,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 11464.95,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 209371.4,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 9880.33,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 28757335.32,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 6833699.92,
            "unit": "ops/sec"
          },
          {
            "name": "escape (4 KiB clean, reused buffer)",
            "value": 650305.25,
            "unit": "ops/sec"
          },
          {
            "name": "escape (4 KiB then &, reused buffer)",
            "value": 646872.9,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "dsnxmoreno@gmail.com",
            "name": "David Sancho",
            "username": "davesnx"
          },
          "committer": {
            "email": "noreply@github.com",
            "name": "GitHub",
            "username": "web-flow"
          },
          "distinct": true,
          "id": "0bfae33c953830d21e8b8bd6da1ab5338d159f86",
          "message": "Keep one spare render buffer per domain on OCaml 5 (#73)\n\n* Keep one spare render buffer per domain on OCaml 5\n\n* Test rendering on several domains at once",
          "timestamp": "2026-12-30T19:11:06+01:00",
          "tree_id": "899db184b5fe6932d9577240ebabcd74a3662845",
          "url": "https://github.com/davesnx/html_of_jsx/commit/0bfae33c953830d21e8b8bd6da1ab5338d159f86"
        },
        "date": 1798654880825,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial (static)",
            "value": 322131213.85,
            "unit": "ops/sec"
          },
          {
            "name": "Formatted text",
            "value": 9659169.45,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 96162.63,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 23811.38,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 8827.36,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows, prebuilt writer)",
            "value": 16396.03,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 8108.47,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 102327.99,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 26235.38,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 9587.15,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 195284.8,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 8921.97,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 32117104.5,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 7377257.31,
            "unit": "ops/sec"
          },
          {
            "name": "escape (4 KiB clean, reused buffer)",
            "value": 603707.19,
            "unit": "ops/sec"
          },
          {
            "name": "escape (4 KiB then &, reused buffer)",
            "value": 600835.67,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "dsnxmoreno@gmail.com",
            "name": "David Sancho",
            "username": "davesnx"
          },
          "committer": {
            "email": "noreply@github.com",
            "name": "GitHub",
            "username": "web-flow"
          },
          "distinct": true,
          "id": "d0f3ac156568d1a9280ec1786f47b7edd0bbc286",
          "message": "Render SVG attributes under their real names and accept webview allowfullscreen (#74)",
          "timestamp": "2026-12-30T19:11:02+01:00",
          "tree_id": "749e1aad93446480bb998fccab80a5ef09b8f157",
          "url": "https://github.com/davesnx/html_of_jsx/commit/d0f3ac156568d1a9280ec1786f47b7edd0bbc286"
        },
        "date": 1798654885623,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial (static)",
            "value": 522096856.55,
            "unit": "ops/sec"
          },
          {
            "name": "Formatted text",
            "value": 18987828.93,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 161840.63,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 39419.19,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 14618.68,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows, prebuilt writer)",
            "value": 25913.8,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 12912.19,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 166273.91,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 40652.83,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 14887.56,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 327949.49,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 14487.97,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 44715397.51,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 10044408.34,
            "unit": "ops/sec"
          },
          {
            "name": "escape (4 KiB clean, reused buffer)",
            "value": 940741.69,
            "unit": "ops/sec"
          },
          {
            "name": "escape (4 KiB then &, reused buffer)",
            "value": 932024.29,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "dsnxmoreno@gmail.com",
            "name": "David Sancho",
            "username": "davesnx"
          },
          "committer": {
            "email": "noreply@github.com",
            "name": "GitHub",
            "username": "web-flow"
          },
          "distinct": true,
          "id": "d9c8467d7a14188dbb5818ae67a06194381aa393",
          "message": "Share attribute value lists and index tags lazily in the PPX (#75)",
          "timestamp": "2026-12-30T19:24:27+01:00",
          "tree_id": "a8fca577083a1bca0ab6219603667e92da63a3c9",
          "url": "https://github.com/davesnx/html_of_jsx/commit/d9c8467d7a14188dbb5818ae67a06194381aa393"
        },
        "date": 1798655689616,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial (static)",
            "value": 513958206.58,
            "unit": "ops/sec"
          },
          {
            "name": "Formatted text",
            "value": 11375295.16,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 114106.02,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 28795.16,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 11042.47,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows, prebuilt writer)",
            "value": 20347.42,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 9639.68,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 115267.44,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 29290.32,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 11713.76,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 225916.98,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 10105.12,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 31967150.33,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 7857316.85,
            "unit": "ops/sec"
          },
          {
            "name": "escape (4 KiB clean, reused buffer)",
            "value": 649612.83,
            "unit": "ops/sec"
          },
          {
            "name": "escape (4 KiB then &, reused buffer)",
            "value": 648353.61,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "dsnxmoreno@gmail.com",
            "name": "David Sancho",
            "username": "davesnx"
          },
          "committer": {
            "email": "noreply@github.com",
            "name": "GitHub",
            "username": "web-flow"
          },
          "distinct": true,
          "id": "a8fa49b6b731eb59800b42a6492b612fc0187fa0",
          "message": "Stream PPX markup in chunks from JSX.render_streaming (#76)",
          "timestamp": "2026-12-30T19:36:43+01:00",
          "tree_id": "d141fb3a409bf948144751d2f1887f3be90e6d6c",
          "url": "https://github.com/davesnx/html_of_jsx/commit/a8fa49b6b731eb59800b42a6492b612fc0187fa0"
        },
        "date": 1798656429615,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial (static)",
            "value": 366167797.2,
            "unit": "ops/sec"
          },
          {
            "name": "Formatted text",
            "value": 9978987.46,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 96604.75,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 24155.59,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 8950.37,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows, prebuilt writer)",
            "value": 16566.53,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 8397.29,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 103071.44,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 26120.14,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 9757.33,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 197068.62,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 9034.94,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 31423651.89,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 8026088.92,
            "unit": "ops/sec"
          },
          {
            "name": "escape (4 KiB clean, reused buffer)",
            "value": 603870.97,
            "unit": "ops/sec"
          },
          {
            "name": "escape (4 KiB then &, reused buffer)",
            "value": 601833.14,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "dsnxmoreno@gmail.com",
            "name": "David Sancho",
            "username": "davesnx"
          },
          "committer": {
            "email": "noreply@github.com",
            "name": "GitHub",
            "username": "web-flow"
          },
          "distinct": true,
          "id": "c008f553fe49bd88864ad20ab3ec56e7d8c5ca16",
          "message": "Format PPX-generated markup in JSX.pp (#77)",
          "timestamp": "2026-12-31T13:47:39+01:00",
          "tree_id": "0d0f1f02d7e5ce20cf043f681cd7ca7415d2a53f",
          "url": "https://github.com/davesnx/html_of_jsx/commit/c008f553fe49bd88864ad20ab3ec56e7d8c5ca16"
        },
        "date": 1798721878382,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial (static)",
            "value": 263384125.07,
            "unit": "ops/sec"
          },
          {
            "name": "Formatted text",
            "value": 9220309.14,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 87686.87,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 22644.46,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 8198.82,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows, prebuilt writer)",
            "value": 15657.57,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 7668.03,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 90571.81,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 23015.96,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 8746.06,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 180348.86,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 7988.44,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 27140427.12,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 6605655.45,
            "unit": "ops/sec"
          },
          {
            "name": "escape (4 KiB clean, reused buffer)",
            "value": 583127.07,
            "unit": "ops/sec"
          },
          {
            "name": "escape (4 KiB then &, reused buffer)",
            "value": 577548.09,
            "unit": "ops/sec"
          }
        ]
      },
      {
        "commit": {
          "author": {
            "email": "dsnxmoreno@gmail.com",
            "name": "David Sancho",
            "username": "davesnx"
          },
          "committer": {
            "email": "noreply@github.com",
            "name": "GitHub",
            "username": "web-flow"
          },
          "distinct": true,
          "id": "183bca3e7b5cf2f82939aa9f0da8c9af1c39803e",
          "message": "Reuse a spare buffer in JSX.render_to_channel (#78)",
          "timestamp": "2026-12-31T18:57:37+01:00",
          "tree_id": "2da8792c8e156983c81572c4fbc41a6e1cbbdabd",
          "url": "https://github.com/davesnx/html_of_jsx/commit/183bca3e7b5cf2f82939aa9f0da8c9af1c39803e"
        },
        "date": 1798740519148,
        "tool": "customBiggerIsBetter",
        "benches": [
          {
            "name": "Trivial (static)",
            "value": 545647231.13,
            "unit": "ops/sec"
          },
          {
            "name": "Formatted text",
            "value": 11375850.68,
            "unit": "ops/sec"
          },
          {
            "name": "Dashboard",
            "value": 109742.95,
            "unit": "ops/sec"
          },
          {
            "name": "Blog (50 comments)",
            "value": 28434.26,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows)",
            "value": 11134.88,
            "unit": "ops/sec"
          },
          {
            "name": "Table (100 rows, prebuilt writer)",
            "value": 19596.44,
            "unit": "ops/sec"
          },
          {
            "name": "E-commerce",
            "value": 10088.52,
            "unit": "ops/sec"
          },
          {
            "name": "Form",
            "value": 109473.59,
            "unit": "ops/sec"
          },
          {
            "name": "Deep tree (50)",
            "value": 29322,
            "unit": "ops/sec"
          },
          {
            "name": "Wide tree (100)",
            "value": 11769.67,
            "unit": "ops/sec"
          },
          {
            "name": "Shallow tree",
            "value": 218215.15,
            "unit": "ops/sec"
          },
          {
            "name": "Props heavy",
            "value": 10044.89,
            "unit": "ops/sec"
          },
          {
            "name": "escape (clean)",
            "value": 30446418.38,
            "unit": "ops/sec"
          },
          {
            "name": "escape (dirty)",
            "value": 7109662.5,
            "unit": "ops/sec"
          },
          {
            "name": "escape (4 KiB clean, reused buffer)",
            "value": 651522.1,
            "unit": "ops/sec"
          },
          {
            "name": "escape (4 KiB then &, reused buffer)",
            "value": 646589.19,
            "unit": "ops/sec"
          }
        ]
      }
    ]
  }
}