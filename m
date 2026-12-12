Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797076250;
	b=CYwof4MouZop/U1Ic8YiAbpN62wznesVc+pdmiy1s//gRqudHjRf0nSp8jg2VbTm27PX
	 bVbcthxyLNQVmaSn90vH8CFxOH1RiY+KzfYdngPVWlFz5rALHUoBkHQK7Sw/412uCFRX6
	 jkd4iVvTBQl6T6CadJs6h7QytylSAmpmo05hdgMRFX+TzKfrxLnTi+ZXQETur41DqMU/x
	 wGoxlo8mq56IzWdHdrAlO2XkQGnDJC5Y5BV0l4HOOtl6OGJlVRyCkwpU12f/9u5vzb6Ol
	 It735LhxZIBEc0VxIOlryxAnne2q/6By2VFKNPggN+vW0XBhkoDzWeIB1jhMpWHyU2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797076250;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=M37NkdhaMR6FokjLvSCdL8JZQknFExXG/K10iRzB5FU=;
	b=ktIPn9eT1uP6qWHQLQ337ODelQ2gSSok+2fcD4kq93rwQZCQgXkEGsevfs40OyI0WT9v
	 WoKO+nQcEL9V8JaGjhaDHjyW+99ih6M1wTlJH/XABeniUrvsQa1LoOj0IROmoKGeIx68O
	 6ghzda7p1L+f/AoRP5rC/zF9YoKhjRw3EI5aCDJGPF1BL660gvlXTydFF5KY7Pn/Ift+j
	 fDuqfkNTkUgqB0fey8UNLSmrbsIdkV/p2A5ImHXQUcO8Th0A2F47U9s5DtjPaz123lVpc
	 WibaJEK/Yt+MJNkzOEc6D+/wfdA3FB+ZnE2xg9MTqSbyVl95oGqcKpt6qY/eG/b1aTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oTWo0jWB;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4960606A31A
	for <git@vger.kernel.org>; Sat, 12 Dec 2026 11:50:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4960606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oTWo0jWB
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b53db3d0a5so976069a91.0
        for <git@vger.kernel.org>; Sat, 12 Dec 2026 03:50:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797076249; x=1797681049; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M37NkdhaMR6FokjLvSCdL8JZQknFExXG/K10iRzB5FU=;
        b=oTWo0jWBUhEuFA6YDJwOlxmWYWZhoTBmHic1EYPI09JQx1xhreQS06I2eYjFfHiRjW
         cYkdTcDeqyYhFF1pHdQNJpHEaCVoFGr1k2ira2rtcxnEB51M9ZcdnS+I89pczpLIlkRl
         LahnQxMhBlSq466kz+ImuDy8b2O3aQqKgqYx2+lJ+hHgfMFj/0H4gur+tv2CtBtq4/LG
         tsQBW0pvTPVkzZLmGWmp+snJUjazfhefGz+w0GOEA+deKGGCHZrruRKItgif0BrMT4zl
         7LujTooe8rhwAx8gTaBHHN5XApT7QQnlXK8Vy+MjugQiYDjYN+0wfFBtgCopijbggW8+
         3Uxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797076249; x=1797681049;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M37NkdhaMR6FokjLvSCdL8JZQknFExXG/K10iRzB5FU=;
        b=yIHk0LTIuDlX15xluX55111flosRmeQszXETtuLI+K5qD7caSmYiDXk8o+B9uxiYoa
         Ub0cO6mzk2NnUV9IqsscnIKqvCH5sy35fYsOQln69LSbVyS6B9P9FRJep19w/CeES9if
         0htDTOMofPR+u8zQ9Y1srrlOQQKVc9EmK46+Me12fl1XTHabomEWe0bHeoqKUFWXMfUm
         GW91XmG0JVM68J4y/r+9Bsb+HrdtTwAvOcC4V9ieNpx10YPpfRS3FaevT8u6HOLo6NSU
         5Js3gGU9sRFhdvPtTRXRpAqeP0UANdbVonqPdgYxFtEUPukGD39AbamUwe8Oc/tx9wSW
         DY7w==
X-Gm-Message-State: AB4q+uGjnN2d9EUgoU+J7KhXF0NGu3uxAqhDSUh7sVCBa5YoSSNv97ni
	Jt3thRxkVHu04w2wxUyk9X8Ipdj5irqt8JzfpLOuU5ad2D8FQzFRSr4I7WT+7D6G
X-Gm-Gg: AZFdTZdt6wIKKyma9Sc3CsywKfhOwG/YsVyaK9LRLWEPwIzHAyvqEpUlajRI/rZcYNT
	QxFumQUOVNT4Dt+VAxyphZnG6FjqTtXwBScdoUMDbRKBmPZNWB27UAr01h6jVCoUfKr/Af/zUbh
	gY3Yrg8rmYvoTTVkBpwi4xYEdO9TbUarfO5HPqi9prRDv+yvRAJ3WqXkfC1PcOYdjsNcUAqZU8F
	grqTi06RStOQrYoLpBsAHerq89Rzd6PxjALR9eAf6WkWbW/bXY1hqzwDl03aoe/6TPAybMAvgrZ
	xklqvma+Lsi8iEGoUblQzd2yhi2Wv92lB3Wdvs96ecwTYdnNv6RTQlzvl1tQewwVfIs92BiZX4S
	z0JoT2b7RuKrA9xgpTackYpVOKQsgNYBhxCbZYi3EuqSf79LN4Y4O6zYW6cCK24XqymzHWrx3he
	31gmqo+e5Ia/PVS8pT1Fswt/pfrzYDxhDu3bKzRdS8IjybJmbdEhd2a9oYiV3RsdgSbF9Tk76+j
	0fCbeEqtFMyEob7pXkJGmom8MhwOlproZ9EicqEHu9JXM9Q5I06oOfefw6PjPXKm6mbMSoUr1eN
	wrBYedhYQg0mUw6D51LHGWM0rdRnove4Ue6aMKutJLpmaurxIw==
X-Received: by 2002:a17:90b:5590:b0:3b0:9cc6:62c1 with SMTP id 98e67ed59e1d1-3b8ea05cc8cmr394940a91.63.1797076248858;
        Sat, 12 Dec 2026 03:50:48 -0800 (PST)
Received: from aeron-host ([103.177.178.109])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea3f8149e0sm133602b3a.0.2026.12.12.03.50.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:50:48 -0800 (PST)
From: Abhishek Agarwal <agab0323@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Jacob Keller <jacob.keller@gmail.com>,
	Adrian Ratiu <adrian.ratiu@collabora.com>
Subject: [PATCH v3 1/4] parse-options: add OPT__JOBS()
Date: Sat, 12 Dec 2026 17:20:13 +0530
Message-ID: <20261212115016.213564-2-agab0323@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261212115016.213564-1-agab0323@gmail.com>
References: <20261202171328.805150-1-agab0323@gmail.com>
 <20261212115016.213564-1-agab0323@gmail.com>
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

"git clone", "git fetch" and "git submodule update" each have a
-j/--jobs option for the number of parallel jobs, and parse it with
OPT_INTEGER(). A negative value makes no sense for any of them.
"git submodule update" rejects one after parsing the command line,
while "git clone" and "git fetch" do not check it at all. The next two
commits have the details.

Add OPT__JOBS() for such options, so that they can share one check
while the command line is parsed. Like the other OPT__*() macros, it
always uses the same names, "-j" and "--jobs", as all three commands
do.

It takes a non-negative decimal integer, parsed with strtol_i().
Unlike OPT_INTEGER(), it does not accept a 'k', 'm' or 'g' suffix, so
"--jobs=1k" gives an error instead of 1024 jobs. As negative values
are rejected, a negative initial value can still mean that the option
was not given, as -1 does in clone and fetch.

"--no-jobs" sets the value to 1, i.e. no parallel jobs. OPT_INTEGER()
sets 0 for it instead, which all three commands take as one job per
CPU, the opposite of what "--no-jobs" says.

The value is stored in an int rather than an unsigned int, as the
callers keep the number of jobs in int variables, and being able to
ask for more than INT_MAX jobs would make no practical difference.
The error messages are the ones that "git submodule update --jobs"
and many other options already use, so there is nothing new to
translate.

The test helper had "-j" as a second way to set the integer that "-i"
sets. Move that to "-J", so that OPT__JOBS() can be tested there.

Suggested-by: Junio C Hamano <gitster@pobox.com>
Helped-by: Patrick Steinhardt <ps@pks.im>
Signed-off-by: Abhishek Agarwal <agab0323@gmail.com>
---
 .../technical/api-parse-options.adoc          |  7 +++
 parse-options-cb.c                            | 14 ++++++
 parse-options.h                               | 10 ++++
 t/helper/test-parse-options.c                 |  5 +-
 t/t0040-parse-options.sh                      | 50 ++++++++++++++++++-
 5 files changed, 83 insertions(+), 3 deletions(-)

diff --git a/Documentation/technical/api-parse-options.adoc b/Documentation/technical/api-parse-options.adoc
index c0ebe50e1b..ff5269aa2c 100644
--- a/Documentation/technical/api-parse-options.adoc
+++ b/Documentation/technical/api-parse-options.adoc
@@ -248,6 +248,13 @@ with `flags` set to `0`.
 `OPT__FORCE(&int_var, description, flags)`::
 	Add `-f, --force`.
 
+`OPT__JOBS(&int_var, description)`::
+	Add `-j, --jobs=<n>` for a number of parallel jobs. `<n>` must be
+	a non-negative decimal integer that fits into an `int`, and is put
+	into `int_var`. `--no-jobs` sets `int_var` to 1. As negative values
+	are rejected, a negative initial value of `int_var` can be used to
+	tell that the option was not given.
+
 `OPT__QUIET(&int_var, description)`::
 	Add `-q, --quiet`.
 
diff --git a/parse-options-cb.c b/parse-options-cb.c
index 976cc86385..a4a724a865 100644
--- a/parse-options-cb.c
+++ b/parse-options-cb.c
@@ -47,6 +47,20 @@ int parse_opt_expiry_date_cb(const struct option *opt, const char *arg,
 	return 0;
 }
 
+int parse_opt_jobs_cb(const struct option *opt, const char *arg, int unset)
+{
+	int jobs;
+
+	if (unset)
+		jobs = 1;
+	else if (strtol_i(arg, 10, &jobs))
+		return error(_("invalid value for '%s': '%s'"), "--jobs", arg);
+	else if (jobs < 0)
+		return error(_("'%s' cannot be negative"), "--jobs");
+	*(int *)opt->value = jobs;
+	return 0;
+}
+
 int parse_opt_color_flag_cb(const struct option *opt, const char *arg,
 			    int unset)
 {
diff --git a/parse-options.h b/parse-options.h
index 63186eb15a..4405c21539 100644
--- a/parse-options.h
+++ b/parse-options.h
@@ -648,6 +648,7 @@ struct option *parse_options_concat(const struct option *a, const struct option
 /*----- some often used options -----*/
 int parse_opt_abbrev_cb(const struct option *, const char *, int);
 int parse_opt_expiry_date_cb(const struct option *, const char *, int);
+int parse_opt_jobs_cb(const struct option *, const char *, int);
 int parse_opt_color_flag_cb(const struct option *, const char *, int);
 int parse_opt_verbosity_cb(const struct option *, const char *, int);
 /* value is struct oid_array* */
@@ -695,6 +696,15 @@ int parse_opt_tracking_mode(const struct option *, const char *, int);
 	.flags = PARSE_OPT_OPTARG, \
 	.callback = &parse_opt_abbrev_cb, \
 }
+#define OPT__JOBS(var, h) { \
+	.type = OPTION_CALLBACK, \
+	.short_name = 'j', \
+	.long_name = "jobs", \
+	.value = (var), \
+	.argh = N_("n"), \
+	.help = (h), \
+	.callback = parse_opt_jobs_cb, \
+}
 #define OPT__SUPER_PREFIX(var) \
 	OPT_STRING_F(0, "super-prefix", (var), N_("prefix"), \
 		N_("prefixed path to initial superproject"), PARSE_OPT_HIDDEN)
diff --git a/t/helper/test-parse-options.c b/t/helper/test-parse-options.c
index 65333da5df..579846028f 100644
--- a/t/helper/test-parse-options.c
+++ b/t/helper/test-parse-options.c
@@ -7,6 +7,7 @@
 static int boolean = 0;
 static int integer = 0;
 static unsigned long unsigned_integer = 0;
+static int jobs;
 static timestamp_t timestamp;
 static int abbrev = 7;
 static int verbose = -1; /* unspecified */
@@ -143,9 +144,10 @@ int cmd__parse_options(int argc, const char **argv)
 		OPT_GROUP(""),
 		OPT_INTEGER('i', "integer", &integer, "get a integer"),
 		OPT_INTEGER(0, "i16", &i16, "get a 16 bit integer"),
-		OPT_INTEGER('j', NULL, &integer, "get a integer, too"),
+		OPT_INTEGER('J', NULL, &integer, "get a integer, too"),
 		OPT_UNSIGNED('u', "unsigned", &unsigned_integer, "get an unsigned integer"),
 		OPT_UNSIGNED(0, "u16", &u16, "get a 16 bit unsigned integer"),
+		OPT__JOBS(&jobs, "get a number of jobs"),
 		OPT_SET_INT(0, "set23", &integer, "set integer to 23", 23),
 		OPT_CMDMODE(0, "mode1", &integer, "set integer to 1 (cmdmode option)", 1),
 		OPT_CMDMODE(0, "mode2", &integer, "set integer to 2 (cmdmode option)", 2),
@@ -232,6 +234,7 @@ int cmd__parse_options(int argc, const char **argv)
 	show(&expect, &ret, "i16: %"PRIdMAX, (intmax_t) i16);
 	show(&expect, &ret, "unsigned: %lu", unsigned_integer);
 	show(&expect, &ret, "u16: %"PRIuMAX, (uintmax_t) u16);
+	show(&expect, &ret, "jobs: %d", jobs);
 	show(&expect, &ret, "timestamp: %"PRItime, timestamp);
 	show(&expect, &ret, "string: %s", string ? string : "(not set)");
 	show(&expect, &ret, "abbrev: %d", abbrev);
diff --git a/t/t0040-parse-options.sh b/t/t0040-parse-options.sh
index b83e597ff4..d5f586f78a 100755
--- a/t/t0040-parse-options.sh
+++ b/t/t0040-parse-options.sh
@@ -23,9 +23,10 @@ usage: test-tool parse-options <options>
     -i, --[no-]integer <n>
                           get a integer
     --[no-]i16 <n>        get a 16 bit integer
-    -j <n>                get a integer, too
+    -J <n>                get a integer, too
     -u, --unsigned <n>    get an unsigned integer
     --u16 <n>             get a 16 bit unsigned integer
+    -j, --[no-]jobs <n>   get a number of jobs
     --[no-]set23          set integer to 23
     --mode1               set integer to 1 (cmdmode option)
     --mode2               set integer to 2 (cmdmode option)
@@ -160,12 +161,50 @@ test_expect_success 'OPT_UNSIGNED() 3giga' '
 	check unsigned: 3221225472 -u 3g
 '
 
+test_expect_success 'OPT__JOBS() simple' '
+	check jobs: 8 --jobs=8
+'
+
+test_expect_success 'OPT__JOBS() short' '
+	check jobs: 3 -j 3
+'
+
+test_expect_success 'OPT__JOBS() zero' '
+	check jobs: 0 --jobs=0
+'
+
+test_expect_success 'OPT__JOBS() rejects a unit suffix' '
+	test_must_fail test-tool parse-options --jobs=2k >out 2>err &&
+	test_grep "invalid value for ${SQ}--jobs${SQ}: ${SQ}2k${SQ}" err &&
+	test_must_be_empty out
+'
+
+test_expect_success 'OPT__JOBS() negated' '
+	check jobs: 1 --jobs=8 --no-jobs
+'
+
+test_expect_success 'OPT__JOBS() rejects a negative value' '
+	test_must_fail test-tool parse-options --jobs=-1 >out 2>err &&
+	test_grep "${SQ}--jobs${SQ} cannot be negative" err &&
+	test_must_be_empty out
+'
+
+test_expect_success 'OPT__JOBS() rejects a value that is not an int' '
+	test_must_fail test-tool parse-options --jobs=abc >out 2>err &&
+	test_grep "invalid value for ${SQ}--jobs${SQ}: ${SQ}abc${SQ}" err &&
+	test_must_be_empty out &&
+	test_must_fail test-tool parse-options --jobs=3000000000 >out 2>err &&
+	test_grep "invalid value for ${SQ}--jobs${SQ}: ${SQ}3000000000${SQ}" err &&
+	test_must_be_empty out
+'
+
 cat >expect <<\EOF
 boolean: 2
 integer: 1729
 i16: 0
 unsigned: 16384
 u16: 0
+jobs: 0
 timestamp: 0
 string: 123
 abbrev: 7
@@ -188,6 +227,7 @@ integer: 1729
 i16: 9000
 unsigned: 16384
 u16: 32768
+jobs: 0
 timestamp: 0
 string: 321
 abbrev: 10
@@ -213,6 +253,7 @@ test_expect_success 'abbreviate to something longer than SHA1 length' '
 	i16: 0
 	unsigned: 0
 	u16: 0
+	jobs: 0
 	timestamp: 0
 	string: (not set)
 	abbrev: 100
@@ -289,6 +330,7 @@ integer: 13
 i16: 0
 unsigned: 0
 u16: 0
+jobs: 0
 timestamp: 0
 string: 123
 abbrev: 7
@@ -302,7 +344,7 @@ arg 02: --boolean
 EOF
 
 test_expect_success 'intermingled arguments' '
-	test-tool parse-options a1 --string 123 b1 --boolean -j 13 -- --boolean \
+	test-tool parse-options a1 --string 123 b1 --boolean -J 13 -- --boolean \
 		>output 2>output.err &&
 	test_must_be_empty output.err &&
 	test_cmp expect output
@@ -314,6 +356,7 @@ integer: 2
 i16: 0
 unsigned: 0
 u16: 0
+jobs: 0
 timestamp: 0
 string: (not set)
 abbrev: 7
@@ -383,6 +426,7 @@ integer: 4
 i16: 0
 unsigned: 0
 u16: 0
+jobs: 0
 timestamp: 0
 string: (not set)
 abbrev: 7
@@ -410,6 +454,7 @@ integer: 23
 i16: 0
 unsigned: 0
 u16: 0
+jobs: 0
 timestamp: 0
 string: (not set)
 abbrev: 7
@@ -491,6 +536,7 @@ integer: 0
 i16: 0
 unsigned: 0
 u16: 0
+jobs: 0
 timestamp: 0
 string: (not set)
 abbrev: 7
-- 
2.56.0

