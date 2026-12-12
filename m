Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797076253;
	b=Lb9XpWLh8Q2c9TSjm7trOwzYZJPWAbK7t99khOyM03hZNeKopMbPB9OO8Cv6Ocmu97/s
	 NvDdrlfmcxHFQiwj53U/Tv4QYG/lf3hidVjlM5V6SeQb+1FfU60pFhjw9osBrkX7LcNeP
	 zKE01uncsA2W77l4fWcjj1559uquBoGnI2doefaAI0c/boMfrmmbFfj6sluG2fjdJHwEZ
	 C9PIGOK39R8vpNxSKG0zdvn/oA5RIWKH4TEUFIVJ7AxPArVCjuLClUlif6CxffVAqI/pN
	 Dv5BVO7NbWw4ZZxtYIrLp05IaNtAMdtphbYerk+VdOYcg9LPgEcC05EAyo0qwS01IiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797076253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kyV2Gk2xUgSmu3VqiY2lUWgLY53fFtGriqsgSfhxh1s=;
	b=OghDsbkyfmsBFRMbcODl+slqX5xVVKrznXb+eD65SG8y6kdBa+MKQIQ7DcDGgadWKcvM
	 NZ5n0KNexvz4nHFWhaTIFn1A+jVluTgMnSUk0BzeHHI+Eaad7bzYvBWtgbEeKoZIEm3rS
	 Zmb8airoSRxwkYCdASgG7MwhCwmpUY9Pf/ji4FyiEXiAXz9Lenq/wzFICZxrdv8EhKadp
	 iOVcF9BKt2Dyb3DypPOMnX6TyEGwhf9jYlNBeQNQj2Fv5WDx8pFzHJYfXal421aIHHq+T
	 mSt1RnoemYXjKOZ/BVkOOORUVtuRD6H2GxKha8GcppOvLFEZrr3WW88NZ/s2DYulvFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="SlcKZ6/7";
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD8A6606A31A
	for <git@vger.kernel.org>; Sat, 12 Dec 2026 11:50:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD8A6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SlcKZ6/7
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8dfe501002eso1111465b3a.0
        for <git@vger.kernel.org>; Sat, 12 Dec 2026 03:50:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797076252; x=1797681052; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kyV2Gk2xUgSmu3VqiY2lUWgLY53fFtGriqsgSfhxh1s=;
        b=SlcKZ6/7GGr4nszUJOAL7RjyRaX2SAotnBZkLukr1m6HRFNeNQdcxRnhUByj9DbHQz
         Z69bWn2ngbQEtjVahA31l2v82gEERDX3rnnBNOhQbUizfOrOF8F90q0HFa3Mb1r5R0I0
         BSl03G7QfWdilad5OnYbUbXsJzVgk57chKi8Kdxxk4XMmPdP0e2+FHto6tt1qTcePzqg
         pH4T/ZO0DRuf+4N1cZ9pepXIq1K9xAUYGpmLLATRYaP2nuQj9qDoKsBuXOdpkEkUY1dT
         jVUf2425Z8tN2YcLGzm3K+Su3ICz5Tz8QoB8S/E7AhfwGJ0H6SgTU+H37ORAnHdtSUfb
         9gbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797076252; x=1797681052;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=kyV2Gk2xUgSmu3VqiY2lUWgLY53fFtGriqsgSfhxh1s=;
        b=2osl+5OOZS8OJ5zpCNvICI7ElutbXgDFUiMUtYRzX+HId+B95fHkJ8D9V3D6Vbew4A
         wVXzOaeC//2qZdJJFBG0uPkoO2vkSKkWP0zYKcnLvcrvt30q4aWPx8Ef3GPuxvrE4unO
         XJCtHCYMvK+tt38VRdfCCT8LhXzSa4aLgwosLo0qwqrj0BblpcfbohVxVZpBiuZUvxqd
         fxcDT3qziTRHgCNApCceWIlOsVvjp759UzCQjHPdKx/Ph6M0W7zeNeZGsQudTDn8RYAL
         Xaq2QRCMPon0i1iwvHfkGgaabNvbROROtosYKzrnXsiheoYfarGM0hCJHE2g183ELOTw
         heBw==
X-Gm-Message-State: AB4q+uFHbR/kwUtJfhmyD5CLzAr5mnq6OsN2fsr0exgCXgHp2UOoOG7c
	SL6Ph/AhR0m8HrTSGo0pgr4Zrb/hRdH3zegRkF1YmFpeBCDcKLGWLPbv8sXPMnFw
X-Gm-Gg: AZFdTZcdS0tDZfWK3iVljlZ7UB1LHJ2DjDH4PEndzoXugPiz0c9/q1+RHTJriExio3E
	8B19X/YCHRzHseHboIQEz8z8Y2u0EWVn8xuZPHh3ytJHjOsADJxCZvWOf4swu+bHf8cPRV/9fjL
	jONRxaI/LiFnGt+Ls1I1SvE5wuDCTAWRbXuxDe6AA4RfgXnWjzMoMOcn8M0A7AR9At8OaTWBPMe
	zW6tQNAC/eZBzEhInQndo+iyLDOLjD/9FchPoDnAA78tgHeCrvuqsG+a4xn1ZcG32d/TMkkUoER
	mmou2GiI1nhxbGWKVkTy1dnTJZxcjngCgQhHP/vEqvbFCI5LRZsqT8D1l2lecN+eAPFQ/qZUgow
	88gLXoooVxnsHpnUgzrTNZmErzOX4RmFM4CLPasRxFuErN7dv7qUqp+G75ca1juMTVchRYqFC8m
	6iny6A4Gksxz93X8KKn4h4EcZMOZg/IxdBq4xxjptzsVkD2QuoRcsK9Vjx2YLmY2GdKik6Lh3dU
	a+Q6RDTM2txpDyVqRA4y5EuDTrxL08jv0vsdeqNASImYvJ1AE7rCbMlJ/toXfqYx3Pnxk2ALDOp
	ZQxj7xO4ret3EffTLnDgmLToG44SrspwGvztlQ6SK3t27Dp7xg==
X-Received: by 2002:a05:6a00:4c15:b0:8e9:7071:9cba with SMTP id d2e1a72fcca58-8e98421c4e7mr1153714b3a.33.1797076252142;
        Sat, 12 Dec 2026 03:50:52 -0800 (PST)
Received: from aeron-host ([103.177.178.109])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea3f8149e0sm133602b3a.0.2026.12.12.03.50.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:50:51 -0800 (PST)
From: Abhishek Agarwal <agab0323@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Jacob Keller <jacob.keller@gmail.com>,
	Adrian Ratiu <adrian.ratiu@collabora.com>
Subject: [PATCH v3 2/4] clone: reject a negative --jobs before cloning
Date: Sat, 12 Dec 2026 17:20:14 +0530
Message-ID: <20261212115016.213564-3-agab0323@gmail.com>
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

"git clone --recurse-submodules --jobs=<n>" passes "--jobs=<n>" on to
"git submodule update", but only when <n> is not -1, because max_jobs
starts at -1 to mean that the option was not given. So "--jobs=-1" is
dropped without a word and the submodules are fetched with the default
number of jobs, while "--jobs=-2" is passed on and rejected by
"submodule update". That happens only after the superproject has been
cloned, so the user waits for the whole clone and is left with one
whose submodules are not checked out.

Parse the option with OPT__JOBS(), which rejects a negative value, like
"git submodule update --jobs" and "submodule.fetchJobs" already do.
The error now comes before anything is cloned, and -1 can again only
mean that the option was not given.

Two other things change as well. "--no-jobs" now means one job. It
used to be passed on as "--jobs=0". Since 5d6ad3960b (submodule--helper:
check 'update --jobs' like submodule.fetchJobs, 2026-11-20),
"git submodule update" takes that as one job per CPU; from v2.39 until
then, it failed with a BUG(). And a value with a 'k', 'm' or 'g'
suffix is now rejected like any other value that is not a plain
number, with the "invalid value for" message that other options
already use. Say what "--no-jobs" does in git-clone(1).

Reported-by: Junio C Hamano <gitster@pobox.com>
Signed-off-by: Abhishek Agarwal <agab0323@gmail.com>
---
 Documentation/git-clone.adoc |  2 ++
 builtin/clone.c              |  4 ++--
 t/t7406-submodule-update.sh  | 17 +++++++++++++++++
 3 files changed, 21 insertions(+), 2 deletions(-)

diff --git a/Documentation/git-clone.adoc b/Documentation/git-clone.adoc
index eba60b8333..4d52cdaad1 100644
--- a/Documentation/git-clone.adoc
+++ b/Documentation/git-clone.adoc
@@ -373,9 +373,11 @@ repository uses a non-default object storage.
 
 `-j<n>`::
 `--jobs=<n>`::
+`--no-jobs`::
 	The number of submodules fetched at the same time.
 	Defaults to the `submodule.fetchJobs` option.
 	A value of 0 will use some reasonable default.
+	`--no-jobs` is the same as `--jobs=1`.
 
 _<repository>_::
 	The (possibly remote) _<repository>_ to clone from.  See the
diff --git a/builtin/clone.c b/builtin/clone.c
index 4b9929b980..7bc6fbe260 100644
--- a/builtin/clone.c
+++ b/builtin/clone.c
@@ -999,8 +999,8 @@ int cmd_clone(int argc,
 			.defval = (intptr_t)".",
 		},
 		OPT_ALIAS(0, "recursive", "recurse-submodules"),
-		OPT_INTEGER('j', "jobs", &max_jobs,
-			    N_("number of submodules cloned in parallel")),
+		OPT__JOBS(&max_jobs,
+			  N_("number of submodules cloned in parallel")),
 		OPT_STRING(0, "template", &option_template, N_("template-directory"),
 			   N_("directory from which templates will be used")),
 		OPT_STRING_LIST(0, "reference", &option_required_reference, N_("repo"),
diff --git a/t/t7406-submodule-update.sh b/t/t7406-submodule-update.sh
index 2b5551044a..be221d0985 100755
--- a/t/t7406-submodule-update.sh
+++ b/t/t7406-submodule-update.sh
@@ -1116,6 +1116,23 @@ test_expect_success 'git clone --recurse-submodules --jobs 0 uses the number of
 	test_grep "up to $(test-tool online-cpus) tasks" trace-jobs.out
 '
 
+test_expect_success 'git clone --recurse-submodules rejects a negative --jobs' '
+	test_when_finished "rm -rf super6" &&
+	for jobs in -1 -2
+	do
+		test_must_fail git clone --recurse-submodules --jobs $jobs . super6 2>err &&
+		test_grep "${SQ}--jobs${SQ} cannot be negative" err &&
+		test_path_is_missing super6 || return 1
+	done
+'
+
+test_expect_success 'git clone --recurse-submodules --no-jobs uses one job' '
+	test_when_finished "rm -rf super7 trace-jobs.out" &&
+	GIT_TRACE="$(pwd)/trace-jobs.out" \
+		git -c submodule.fetchJobs=4 clone --recurse-submodules --no-jobs . super7 &&
+	test_grep "up to 1 tasks" trace-jobs.out
+'
+
 test_expect_success 'submodule update --quiet passes quietness to merge/rebase' '
 	(cd super &&
 	 test_commit -C rebasing message &&
-- 
2.56.0

