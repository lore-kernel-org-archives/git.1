Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797076246;
	b=GtZwgklCY64EULrv4pfIqTTIZpJTUEsgnshjVqtVIE/MzVqHdwEF6lrHpmbde9P94A8B
	 LW4wRuzecSHg3TqppwG18U3Gb6UheUJ5/q3ea10N/UeRN4f6QZSjJI8gLSlcaZv3WskOQ
	 OG2yO+FQjYbQssQPhATeRIdeNdl6whfRu1+hbebweCizNk43HtDLOQLaz6bDwv6+O+mFx
	 FYswsbAIWq5Vx6TT6tYGV7ONSzwWxmBb/OkwC7+1/PIAZA/5pFCa6pHAVP6nr4oPLzLj1
	 rGP5W6KYBvUhzTjHb+7qeKPqoFSx6Xwzf9NitcPwE3j24UEe6trCX9bGVODCpMKbzyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797076246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3ySM4/zjS5nT6tKUKvVvk/EzBZ/PJkyHq8tRCZ6MWjk=;
	b=SMx51NjhXg1iF1I7xiHdEuIFBWFBi5D8A4F59VTqR/ZKB0wYzGlBXqDkTrtUIr3lyKwk
	 OKaGiJP7pWIk2xDaOt4sQGV2OGYHMNrqGg3i1FOhzLCsvdkdaRqw7HpM9WIo3nGoQicn9
	 HxsIyoyQQTp2UbiBETJ24hOPzG4ScE9cFVPpvxsFZTzAyfR/iQm/kPE7GoiDuPa0YhtBB
	 oqMnX/ZfzViZZ8JXnDNVQLjuPf9x3/FTURvYZOYC/5rjGilGA8lnJEgGkxIpAle9IyRjt
	 Pb3y4jjO+xMs6K90KO3NPivwg6f/O2QfC7mQ/DleFg9NoKUSxsBVmR5fh4ffX5c021g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MvGA+iHs;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BC5D606A31A
	for <git@vger.kernel.org>; Sat, 12 Dec 2026 11:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BC5D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MvGA+iHs
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so779028b3a.3
        for <git@vger.kernel.org>; Sat, 12 Dec 2026 03:50:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797076245; x=1797681045; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3ySM4/zjS5nT6tKUKvVvk/EzBZ/PJkyHq8tRCZ6MWjk=;
        b=MvGA+iHsbu9sKbLiiCdwkz3fh8JJWA/paCtAIkFMnU3/KOlVx4gw+GT8eXvp0SYHXI
         uZdAtyzitxsQlPEcVWwHaSnxsjaDLcREC3AVe7KwZIp2GuSTzgyp+t25Q0WCEGSiYtK5
         T4zhDcpa8yxsEJVtaBtbU+OMLwS3t0mopULyR1MqO1ojew0HkbMbMKoF+NKmmNgk/VGA
         +Wjd6j8So3RoeT69UUpasO/R9ha5eukr42L7qzhUw9gSQtuocsBWcyNtZl5tRprKswrP
         mJNSsoCzO3TyCaVHu20PQI6Kk18jAQtCaEXVcMe170EfD2gnO+l8OdJ4Yvk0+DrcJLdy
         N+bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797076245; x=1797681045;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3ySM4/zjS5nT6tKUKvVvk/EzBZ/PJkyHq8tRCZ6MWjk=;
        b=slyDPl5rWnnfofCMPiBt8D0eMKnHHYK2QdGcNN8b2ul++S1W6t2P+ExGYp/UsBDTNC
         +UQTe6f2zUzRJV05R+4IEeZwcCYT9+q5+qp26UTtb0FCh24XDHU6LRUIRlTwd08h2zRy
         1vBa/Wu7+woYnqQFY5Jad+5FtHbzRxUjFdbfYcvAJuPgI0zHWsQBYIrzAcnBWSpFe6+t
         PVyv/LUl8zky1H7O2tYqLVVm/Ur2wbicRYwB8SY59eZ7ualRYkJI2u5By0BwMVj7SZxJ
         hBDBfNq4lM3jgLNfnHLls4x8t+cQ3bXoKxkhuuMqic+KJlRdLpP1AXeNrw1cTj6Uz0dz
         /yvA==
X-Gm-Message-State: AB4q+uFwIE4y2yyFObo0/E7d1fj30Zu3i3dpWpxtFpFldNydEDZC7D45
	MM5UGTUpHBUrkJMsUtzIrSLqhBHabXJvgOt84c6rJ9GM4iKyjAAjHUXjvh19FFyD
X-Gm-Gg: AZFdTZcgYg0gJVaN5WRhfSuzTMiHq/u1+3EWzG1pgs9P4PmmwUEnZalNTxBqLBFONIw
	qF7lHsdDWWulxPMpw0uuGahNakukuORqi2vcxzYezjSTEdKpwEGODigbSIeU+5MGGedumh4M/ZH
	2AzW01j4fzpa91Rq7IJi5H5bT0gG3ZfRawCBxbYIw9zCnAyVaXo6e1eIWjDbZSCTnDQ96Yu77AU
	kM+dyssK4nf026pje2ospTFtY0vTjoQ4zsNdTZmMBqndQkwrsfYCtebOke313I50XLwY86MgNhF
	UZNlT08B4m95MBHllU32SmGhJds4U3n4bbccRm81VSCXZqd2O0+M29f9h8rAz1xlZ7x6AnMmECl
	CzWHtodw0RR7sNuohsu+PLINf/TwwL9CCwZOGrOdVOO9AXi+vChN6IctAzBb4YIp42IkeIY2kXS
	P52YDXnIg6sdM/09dyiHkC5fV5hdsc7oDyGT2OxWc3MXUS2G6BquJ+Z4YPD41JThQzMz7Bv+Wua
	GvJTpqcPiFKg/F0GJrXYOVNTDUqBnzJeUi+ur+ECd82bK+KosJt3DcQ0npb50ZMQwwnqHId7eRh
	kNzSS4192hMPoshqqyg4pGHuqYPxDFuP7PvIrR45/LNZ72XMTw==
X-Received: by 2002:a05:6a00:1d0f:b0:8a0:2b8f:ba7b with SMTP id d2e1a72fcca58-8e97f0544cdmr1275240b3a.0.1797076244466;
        Sat, 12 Dec 2026 03:50:44 -0800 (PST)
Received: from aeron-host ([103.177.178.109])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea3f8149e0sm133602b3a.0.2026.12.12.03.50.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:50:44 -0800 (PST)
From: Abhishek Agarwal <agab0323@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Jacob Keller <jacob.keller@gmail.com>,
	Adrian Ratiu <adrian.ratiu@collabora.com>
Subject: [PATCH v3 0/4] clone, fetch: reject a negative --jobs
Date: Sat, 12 Dec 2026 17:20:12 +0530
Message-ID: <20261212115016.213564-1-agab0323@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261202171328.805150-1-agab0323@gmail.com>
References: <20261202171328.805150-1-agab0323@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

"git clone --recurse-submodules" and "git fetch" do not check --jobs
for a negative value, while "git submodule update --jobs",
"submodule.fetchJobs" and "fetch.parallel" reject one. Following
Junio's suggestion [1], this series adds OPT__JOBS() to the
parse-options API and uses it for clone, fetch and "submodule update".

As discussed in [2], OPT__JOBS() stores an int. The callers keep -1 to
mean that --jobs was not given, and the parser rejects a negative
value. The number of jobs is kept in an int all the way from the
command line and the configuration to the run-command API, in clone,
fetch, submodule--helper, submodule.c and submodule-config.c.

"git hook run --jobs" is left alone. Like "hook.jobs", it takes -1 to
mean the number of CPUs, and it already rejects other negative values.

Changes since v2 [3], all following Patrick's review:

 - OPT_JOBS(short, long, var, help) is now OPT__JOBS(var, help), which
   always uses -j and --jobs, like OPT__VERBOSE(). The test helper used
   -j as a second way to set its integer; that is now -J.
 - The number is parsed with strtol_i(), so the 'k', 'm' and 'g'
   suffixes are no longer accepted and "--jobs=1k" is now an error.
 - "--no-jobs" sets 1 instead of 0. All three commands take 0 as one
   job per CPU, so "--no-jobs" did the opposite of what it says [4].
   Junio's sketch in [1] had "--no-jobs" set 0, but there was no deep
   reason behind that choice [5]. git-clone(1) and the documentation
   that git-fetch(1) and git-pull(1) share now say what "--no-jobs"
   does, and new tests in t7406 and t5526 check that it gives one job.
 - The commit messages of 2/4 to 4/4 say what changes for each
   command.

"--jobs=0" is not changed. It still gives one job per CPU, which the
manual pages of all three commands and both configuration variables
call "some reasonable default" [6].

This is not a fix for a regression in 2.98, so it can wait until after
the release. Thanks to Patrick and Junio for the reviews.

[1] https://lore.kernel.org/git/xmqq8q22gget.fsf@gitster.g/
[2] https://lore.kernel.org/git/xmqqpkvc1xso.fsf@gitster.g/
[3] https://lore.kernel.org/git/20261210143938.1453845-1-agab0323@gmail.com/
[4] https://lore.kernel.org/git/axuzn2wyOznasIuC@pks.im/
[5] https://lore.kernel.org/git/xmqq33s3dhuu.fsf@gitster.g/
[6] https://lore.kernel.org/git/20261211144809.33419-1-agab0323@gmail.com/

Abhishek Agarwal (4):
  parse-options: add OPT__JOBS()
  clone: reject a negative --jobs before cloning
  fetch: reject a negative --jobs
  submodule--helper: use OPT__JOBS() for "update --jobs"

 Documentation/fetch-options.adoc              |  2 +
 Documentation/git-clone.adoc                  |  2 +
 .../technical/api-parse-options.adoc          |  7 +++
 builtin/clone.c                               |  4 +-
 builtin/fetch.c                               |  4 +-
 builtin/submodule--helper.c                   |  5 +-
 parse-options-cb.c                            | 14 ++++++
 parse-options.h                               | 10 ++++
 t/helper/test-parse-options.c                 |  5 +-
 t/t0040-parse-options.sh                      | 50 ++++++++++++++++++-
 t/t5514-fetch-multiple.sh                     |  8 +++
 t/t5526-fetch-submodules.sh                   |  9 ++++
 t/t7406-submodule-update.sh                   | 17 +++++++
 13 files changed, 126 insertions(+), 11 deletions(-)

Range-diff against v2:
1:  c036a5a1a8 ! 1:  eb2c77ab2b parse-options: add OPT_JOBS()
    @@ Metadata
     Author: Abhishek Agarwal <agab0323@gmail.com>
     
      ## Commit message ##
    -    parse-options: add OPT_JOBS()
    +    parse-options: add OPT__JOBS()
     
    -    "git clone", "git fetch" and "git submodule update" each have a --jobs
    -    option for the number of parallel jobs, and parse it with
    +    "git clone", "git fetch" and "git submodule update" each have a
    +    -j/--jobs option for the number of parallel jobs, and parse it with
         OPT_INTEGER(). A negative value makes no sense for any of them.
         "git submodule update" rejects one after parsing the command line,
    -    while "git clone" and "git fetch" silently accept it. The next two
    +    while "git clone" and "git fetch" do not check it at all. The next two
         commits have the details.
     
    -    Add OPT_JOBS() for such options, so that they can share one check
    -    while the command line is parsed. It takes a non-negative integer,
    -    with the same 'k', 'm' and 'g' suffixes as OPT_INTEGER(), and like
    -    OPT_INTEGER() it sets the value to 0 for "--no-<option>". As negative
    -    values are rejected, a negative initial value can still mean that the
    -    option was not given, as -1 does in clone and fetch.
    +    Add OPT__JOBS() for such options, so that they can share one check
    +    while the command line is parsed. Like the other OPT__*() macros, it
    +    always uses the same names, "-j" and "--jobs", as all three commands
    +    do.
    +
    +    It takes a non-negative decimal integer, parsed with strtol_i().
    +    Unlike OPT_INTEGER(), it does not accept a 'k', 'm' or 'g' suffix, so
    +    "--jobs=1k" gives an error instead of 1024 jobs. As negative values
    +    are rejected, a negative initial value can still mean that the option
    +    was not given, as -1 does in clone and fetch.
    +
    +    "--no-jobs" sets the value to 1, i.e. no parallel jobs. OPT_INTEGER()
    +    sets 0 for it instead, which all three commands take as one job per
    +    CPU, the opposite of what "--no-jobs" says.
     
         The value is stored in an int rather than an unsigned int, as the
         callers keep the number of jobs in int variables, and being able to
    @@ Commit message
         and many other options already use, so there is nothing new to
         translate.
     
    +    The test helper had "-j" as a second way to set the integer that "-i"
    +    sets. Move that to "-J", so that OPT__JOBS() can be tested there.
    +
         Suggested-by: Junio C Hamano <gitster@pobox.com>
    +    Helped-by: Patrick Steinhardt <ps@pks.im>
     
      ## Documentation/technical/api-parse-options.adoc ##
     @@ Documentation/technical/api-parse-options.adoc: with `flags` set to `0`.
    - 	scale the provided value by 1024, 1024^2 or 1024^3 respectively.
    - 	The scaled value is put into `unsigned_long_var`.
    + `OPT__FORCE(&int_var, description, flags)`::
    + 	Add `-f, --force`.
      
    -+`OPT_JOBS(short, long, &int_var, description)`::
    -+	Introduce an option for a number of parallel jobs. The argument must
    -+	be a non-negative integer that fits into an `int`, and may include a
    -+	suffix of 'k', 'm' or 'g' like for `OPT_INTEGER`. The value is put
    -+	into `int_var`, and `--no-<long>` sets it to 0. As negative values
    ++`OPT__JOBS(&int_var, description)`::
    ++	Add `-j, --jobs=<n>` for a number of parallel jobs. `<n>` must be
    ++	a non-negative decimal integer that fits into an `int`, and is put
    ++	into `int_var`. `--no-jobs` sets `int_var` to 1. As negative values
     +	are rejected, a negative initial value of `int_var` can be used to
     +	tell that the option was not given.
     +
    - `OPT_EXPIRY_DATE(short, long, &timestamp_t_var, description)`::
    - 	Introduce an option with expiry date argument, see `parse_expiry_date()`.
    - 	The timestamp is put into `timestamp_t_var`.
    + `OPT__QUIET(&int_var, description)`::
    + 	Add `-q, --quiet`.
    + 
     
      ## parse-options-cb.c ##
    -@@
    - #include "environment.h"
    - #include "gettext.h"
    - #include "object-name.h"
    -+#include "parse.h"
    - #include "setup.h"
    - #include "string-list.h"
    - #include "strvec.h"
     @@ parse-options-cb.c: int parse_opt_expiry_date_cb(const struct option *opt, const char *arg,
      	return 0;
      }
      
    -+static const char *jobs_option_name(const struct option *opt,
    -+				    struct strbuf *buf)
    -+{
    -+	if (opt->long_name)
    -+		strbuf_addf(buf, "--%s", opt->long_name);
    -+	else
    -+		strbuf_addf(buf, "-%c", opt->short_name);
    -+	return buf->buf;
    -+}
    -+
     +int parse_opt_jobs_cb(const struct option *opt, const char *arg, int unset)
     +{
    -+	struct strbuf name = STRBUF_INIT;
    -+	int jobs, ret = 0;
    ++	int jobs;
     +
     +	if (unset)
    -+		jobs = 0;
    -+	else if (!git_parse_int(arg, &jobs))
    -+		ret = error(_("invalid value for '%s': '%s'"),
    -+			    jobs_option_name(opt, &name), arg);
    ++		jobs = 1;
    ++	else if (strtol_i(arg, 10, &jobs))
    ++		return error(_("invalid value for '%s': '%s'"), "--jobs", arg);
     +	else if (jobs < 0)
    -+		ret = error(_("'%s' cannot be negative"),
    -+			    jobs_option_name(opt, &name));
    -+
    -+	if (!ret)
    -+		*(int *)opt->value = jobs;
    -+	strbuf_release(&name);
    -+	return ret;
    ++		return error(_("'%s' cannot be negative"), "--jobs");
    ++	*(int *)opt->value = jobs;
    ++	return 0;
     +}
     +
      int parse_opt_color_flag_cb(const struct option *opt, const char *arg,
    @@ parse-options-cb.c: int parse_opt_expiry_date_cb(const struct option *opt, const
      {
     
      ## parse-options.h ##
    -@@ parse-options.h: struct option {
    - 	.help = (h), \
    - 	.callback = parse_opt_expiry_date_cb, \
    - }
    -+#define OPT_JOBS(s, l, v, h) { \
    -+	.type = OPTION_CALLBACK, \
    -+	.short_name = (s), \
    -+	.long_name = (l), \
    -+	.value = (v), \
    -+	.argh = N_("n"), \
    -+	.help = (h), \
    -+	.callback = parse_opt_jobs_cb, \
    -+}
    - #define OPT_CALLBACK(s, l, v, a, h, cb) OPT_CALLBACK_F(s, l, v, a, h, 0, cb)
    - #define OPT_NUMBER_CALLBACK(v, h, cb) { \
    - 	.type = OPTION_NUMBER, \
     @@ parse-options.h: struct option *parse_options_concat(const struct option *a, const struct option
      /*----- some often used options -----*/
      int parse_opt_abbrev_cb(const struct option *, const char *, int);
    @@ parse-options.h: struct option *parse_options_concat(const struct option *a, con
      int parse_opt_color_flag_cb(const struct option *, const char *, int);
      int parse_opt_verbosity_cb(const struct option *, const char *, int);
      /* value is struct oid_array* */
    +@@ parse-options.h: int parse_opt_tracking_mode(const struct option *, const char *, int);
    + 	.flags = PARSE_OPT_OPTARG, \
    + 	.callback = &parse_opt_abbrev_cb, \
    + }
    ++#define OPT__JOBS(var, h) { \
    ++	.type = OPTION_CALLBACK, \
    ++	.short_name = 'j', \
    ++	.long_name = "jobs", \
    ++	.value = (var), \
    ++	.argh = N_("n"), \
    ++	.help = (h), \
    ++	.callback = parse_opt_jobs_cb, \
    ++}
    + #define OPT__SUPER_PREFIX(var) \
    + 	OPT_STRING_F(0, "super-prefix", (var), N_("prefix"), \
    + 		N_("prefixed path to initial superproject"), PARSE_OPT_HIDDEN)
     
      ## t/helper/test-parse-options.c ##
     @@
    @@ t/helper/test-parse-options.c
      static int abbrev = 7;
      static int verbose = -1; /* unspecified */
     @@ t/helper/test-parse-options.c: int cmd__parse_options(int argc, const char **argv)
    - 		OPT_INTEGER('j', NULL, &integer, "get a integer, too"),
    + 		OPT_GROUP(""),
    + 		OPT_INTEGER('i', "integer", &integer, "get a integer"),
    + 		OPT_INTEGER(0, "i16", &i16, "get a 16 bit integer"),
    +-		OPT_INTEGER('j', NULL, &integer, "get a integer, too"),
    ++		OPT_INTEGER('J', NULL, &integer, "get a integer, too"),
      		OPT_UNSIGNED('u', "unsigned", &unsigned_integer, "get an unsigned integer"),
      		OPT_UNSIGNED(0, "u16", &u16, "get a 16 bit unsigned integer"),
    -+		OPT_JOBS(0, "jobs", &jobs, "get a number of jobs"),
    ++		OPT__JOBS(&jobs, "get a number of jobs"),
      		OPT_SET_INT(0, "set23", &integer, "set integer to 23", 23),
      		OPT_CMDMODE(0, "mode1", &integer, "set integer to 1 (cmdmode option)", 1),
      		OPT_CMDMODE(0, "mode2", &integer, "set integer to 2 (cmdmode option)", 2),
    @@ t/helper/test-parse-options.c: int cmd__parse_options(int argc, const char **arg
     
      ## t/t0040-parse-options.sh ##
     @@ t/t0040-parse-options.sh: usage: test-tool parse-options <options>
    -     -j <n>                get a integer, too
    +     -i, --[no-]integer <n>
    +                           get a integer
    +     --[no-]i16 <n>        get a 16 bit integer
    +-    -j <n>                get a integer, too
    ++    -J <n>                get a integer, too
          -u, --unsigned <n>    get an unsigned integer
          --u16 <n>             get a 16 bit unsigned integer
    -+    --[no-]jobs <n>       get a number of jobs
    ++    -j, --[no-]jobs <n>   get a number of jobs
          --[no-]set23          set integer to 23
          --mode1               set integer to 1 (cmdmode option)
          --mode2               set integer to 2 (cmdmode option)
    @@ t/t0040-parse-options.sh: test_expect_success 'OPT_UNSIGNED() 3giga' '
      	check unsigned: 3221225472 -u 3g
      '
      
    -+test_expect_success 'OPT_JOBS() simple' '
    ++test_expect_success 'OPT__JOBS() simple' '
     +	check jobs: 8 --jobs=8
     +'
     +
    -+test_expect_success 'OPT_JOBS() zero' '
    ++test_expect_success 'OPT__JOBS() short' '
    ++	check jobs: 3 -j 3
    ++'
    ++
    ++test_expect_success 'OPT__JOBS() zero' '
     +	check jobs: 0 --jobs=0
     +'
     +
    -+test_expect_success 'OPT_JOBS() kilo' '
    -+	check jobs: 2048 --jobs=2k
    ++test_expect_success 'OPT__JOBS() rejects a unit suffix' '
    ++	test_must_fail test-tool parse-options --jobs=2k >out 2>err &&
    ++	test_grep "invalid value for ${SQ}--jobs${SQ}: ${SQ}2k${SQ}" err &&
    ++	test_must_be_empty out
     +'
     +
    -+test_expect_success 'OPT_JOBS() negated' '
    -+	check jobs: 0 --jobs=8 --no-jobs
    ++test_expect_success 'OPT__JOBS() negated' '
    ++	check jobs: 1 --jobs=8 --no-jobs
     +'
     +
    -+test_expect_success 'OPT_JOBS() rejects a negative value' '
    ++test_expect_success 'OPT__JOBS() rejects a negative value' '
     +	test_must_fail test-tool parse-options --jobs=-1 >out 2>err &&
     +	test_grep "${SQ}--jobs${SQ} cannot be negative" err &&
     +	test_must_be_empty out
     +'
     +
    -+test_expect_success 'OPT_JOBS() rejects a value that is not an int' '
    ++test_expect_success 'OPT__JOBS() rejects a value that is not an int' '
     +	test_must_fail test-tool parse-options --jobs=abc >out 2>err &&
     +	test_grep "invalid value for ${SQ}--jobs${SQ}: ${SQ}abc${SQ}" err &&
     +	test_must_be_empty out &&
    @@ t/t0040-parse-options.sh: integer: 13
      timestamp: 0
      string: 123
      abbrev: 7
    +@@ t/t0040-parse-options.sh: arg 02: --boolean
    + EOF
    + 
    + test_expect_success 'intermingled arguments' '
    +-	test-tool parse-options a1 --string 123 b1 --boolean -j 13 -- --boolean \
    ++	test-tool parse-options a1 --string 123 b1 --boolean -J 13 -- --boolean \
    + 		>output 2>output.err &&
    + 	test_must_be_empty output.err &&
    + 	test_cmp expect output
     @@ t/t0040-parse-options.sh: integer: 2
      i16: 0
      unsigned: 0
2:  c8888f7dbe ! 2:  5d5ff10559 clone: reject a negative --jobs before cloning
    @@ Commit message
         cloned, so the user waits for the whole clone and is left with one
         whose submodules are not checked out.
     
    -    Parse the option with OPT_JOBS(), which rejects a negative value, like
    +    Parse the option with OPT__JOBS(), which rejects a negative value, like
         "git submodule update --jobs" and "submodule.fetchJobs" already do.
         The error now comes before anything is cloned, and -1 can again only
    -    mean that the option was not given. "--no-jobs" still means the same
    -    as "--jobs=0". A value that is not a number is still rejected, now
    -    with the "invalid value for" message that other options already use.
    +    mean that the option was not given.
    +
    +    Two other things change as well. "--no-jobs" now means one job. It
    +    used to be passed on as "--jobs=0". Since 5d6ad3960b (submodule--helper:
    +    check 'update --jobs' like submodule.fetchJobs, 2026-11-20),
    +    "git submodule update" takes that as one job per CPU; from v2.39 until
    +    then, it failed with a BUG(). And a value with a 'k', 'm' or 'g'
    +    suffix is now rejected like any other value that is not a plain
    +    number, with the "invalid value for" message that other options
    +    already use. Say what "--no-jobs" does in git-clone(1).
     
         Reported-by: Junio C Hamano <gitster@pobox.com>
     
    + ## Documentation/git-clone.adoc ##
    +@@ Documentation/git-clone.adoc: repository uses a non-default object storage.
    + 
    + `-j<n>`::
    + `--jobs=<n>`::
    ++`--no-jobs`::
    + 	The number of submodules fetched at the same time.
    + 	Defaults to the `submodule.fetchJobs` option.
    + 	A value of 0 will use some reasonable default.
    ++	`--no-jobs` is the same as `--jobs=1`.
    + 
    + _<repository>_::
    + 	The (possibly remote) _<repository>_ to clone from.  See the
    +
      ## builtin/clone.c ##
     @@ builtin/clone.c: int cmd_clone(int argc,
      			.defval = (intptr_t)".",
    @@ builtin/clone.c: int cmd_clone(int argc,
      		OPT_ALIAS(0, "recursive", "recurse-submodules"),
     -		OPT_INTEGER('j', "jobs", &max_jobs,
     -			    N_("number of submodules cloned in parallel")),
    -+		OPT_JOBS('j', "jobs", &max_jobs,
    -+			 N_("number of submodules cloned in parallel")),
    ++		OPT__JOBS(&max_jobs,
    ++			  N_("number of submodules cloned in parallel")),
      		OPT_STRING(0, "template", &option_template, N_("template-directory"),
      			   N_("directory from which templates will be used")),
      		OPT_STRING_LIST(0, "reference", &option_required_reference, N_("repo"),
    @@ t/t7406-submodule-update.sh: test_expect_success 'git clone --recurse-submodules
     +		test_path_is_missing super6 || return 1
     +	done
     +'
    ++
    ++test_expect_success 'git clone --recurse-submodules --no-jobs uses one job' '
    ++	test_when_finished "rm -rf super7 trace-jobs.out" &&
    ++	GIT_TRACE="$(pwd)/trace-jobs.out" \
    ++		git -c submodule.fetchJobs=4 clone --recurse-submodules --no-jobs . super7 &&
    ++	test_grep "up to 1 tasks" trace-jobs.out
    ++'
     +
      test_expect_success 'submodule update --quiet passes quietness to merge/rebase' '
      	(cd super &&
3:  8b37174325 ! 3:  093ec39b22 fetch: reject a negative --jobs
    @@ Commit message
         value. "git pull" passes "--jobs" on to "git fetch" and behaves the
         same way.
     
    -    Parse the option with OPT_JOBS(), as "git clone" now does, so that a
    +    Parse the option with OPT__JOBS(), as "git clone" now does, so that a
         negative value is rejected while the command line is parsed.
    -    "--no-jobs" still means the same as "--jobs=0".
    +
    +    As in "git clone", "--no-jobs" now means one job, and a value with a
    +    'k', 'm' or 'g' suffix is rejected. "--no-jobs" used to mean the same
    +    as "--jobs=0", which "git fetch" takes as one job per CPU since
    +    c39952b925 (fetch: choose a sensible default with --jobs=0 again,
    +    2023-02-20). Say what "--no-jobs" does in the documentation that
    +    git-fetch(1) and git-pull(1) share.
    +
    + ## Documentation/fetch-options.adoc ##
    +@@ Documentation/fetch-options.adoc: endif::git-pull[]
    + 
    + `-j <n>`::
    + `--jobs=<n>`::
    ++`--no-jobs`::
    + 	Parallelize all forms of fetching up to _<n>_ jobs at a time.
    + +
    + A value of 0 will use some reasonable default.
    ++`--no-jobs` is the same as `--jobs=1`.
    + +
    + If the `--multiple` option was specified, the different remotes will be fetched
    + in parallel. If multiple submodules are fetched, they will be fetched in
     
      ## builtin/fetch.c ##
     @@ builtin/fetch.c: int cmd_fetch(int argc,
    @@ builtin/fetch.c: int cmd_fetch(int argc,
      			    N_("do not fetch all tags (--no-tags)"), TAGS_UNSET),
     -		OPT_INTEGER('j', "jobs", &max_jobs,
     -			    N_("number of submodules fetched in parallel")),
    -+		OPT_JOBS('j', "jobs", &max_jobs,
    -+			 N_("number of submodules fetched in parallel")),
    ++		OPT__JOBS(&max_jobs,
    ++			  N_("number of submodules fetched in parallel")),
      		OPT_BOOL(0, "prefetch", &prefetch,
      			 N_("modify the refspec to place all refs within refs/prefetch/")),
      		OPT_BOOL('p', "prune", &prune,
    @@ t/t5514-fetch-multiple.sh: test_expect_success 'git fetch --multiple --jobs=0 pi
      create_fetch_all_expect () {
      	cat >expect <<-\EOF
      	  one/HEAD -> one/main
    +
    + ## t/t5526-fetch-submodules.sh ##
    +@@ t/t5526-fetch-submodules.sh: test_expect_success 'fetching submodules respects parallel settings' '
    + 	)
    + '
    + 
    ++test_expect_success 'fetching submodules with --no-jobs uses one job' '
    ++	test_when_finished "rm -f downstream/trace.out" &&
    ++	(
    ++		cd downstream &&
    ++		GIT_TRACE=$(pwd)/trace.out git -c submodule.fetchJobs=4 fetch --no-jobs &&
    ++		test_grep "up to 1 tasks" trace.out
    ++	)
    ++'
    ++
    + test_expect_success 'fetching submodule into a broken repository' '
    + 	# Prepare src and src/sub nested in it
    + 	git init src &&
4:  b00ac86791 ! 4:  577515dc15 submodule--helper: use OPT_JOBS() for "update --jobs"
    @@ Metadata
     Author: Abhishek Agarwal <agab0323@gmail.com>
     
      ## Commit message ##
    -    submodule--helper: use OPT_JOBS() for "update --jobs"
    +    submodule--helper: use OPT__JOBS() for "update --jobs"
     
         "git submodule update --jobs" is parsed with OPT_INTEGER(), and a
         negative value is rejected after parse_options() has returned. Parse
    -    it with OPT_JOBS() instead, like "git clone" and "git fetch" now do,
    +    it with OPT__JOBS() instead, like "git clone" and "git fetch" now do,
         so that the check happens while the command line is parsed.
     
         The message for a negative value stays the same, except that it now
         starts with "error:" instead of "fatal:", and git exits with 129
         instead of 128, as for other mistakes on the command line. A value
    -    that is not a number is now rejected with the "invalid value for"
    -    message, as in "git clone" and "git fetch".
    +    that is not a number, or that has a 'k', 'm' or 'g' suffix, is now
    +    rejected with the "invalid value for" message, as in "git clone" and
    +    "git fetch". "--no-jobs" now means one job here, too, but users do not
    +    see that, as git-submodule.sh does not accept "--no-jobs" and
    +    "git clone" passes a number.
     
         The check after parsing can go: "submodule.fetchJobs", which is read
         before the command line is parsed, cannot give a negative value
    @@ builtin/submodule--helper.c: static int module_update(int argc, const char **arg
      			      "specified number of revisions")),
     -		OPT_INTEGER('j', "jobs", &opt.max_jobs,
     -			    N_("parallel jobs")),
    -+		OPT_JOBS('j', "jobs", &opt.max_jobs,
    -+			 N_("parallel jobs")),
    ++		OPT__JOBS(&opt.max_jobs, N_("parallel jobs")),
      		OPT_BOOL(0, "recommend-shallow", &opt.recommend_shallow,
      			    N_("whether the initial clone should follow the shallow recommendation")),
      		OPT__QUIET(&opt.quiet, N_("don't print cloning progress")),

base-commit: effcdde351a5f37d13f21ce6d2af9c61f156cfe6
-- 
2.56.0

