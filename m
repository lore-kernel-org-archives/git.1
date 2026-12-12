Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797076256;
	b=WBX8HfMGVoRdlpH9itmY9htv8VSSnFLPW8VD13mewfs0eZrtfhteXcGtBuiQ/HioJ8nI
	 cZiokBhjV9xymIMZGzmdeHYor7HmCI2edrwgpJALTHVpuG64m+3XQsBdYPjHe34qJqv7H
	 sb/X4e+Lm1F56js4J1+c+UCKBAEz9ljDwa0xRQZiNAMEnxjwcwp2LvYp4cwDTzCk5SkY0
	 Ya4QdHONcqaOnZniz10LQjddC3M06hDcJS01ikwoXy+ap2WHxj0RHTBYvjItQkGmHA0/1
	 zzpE019L0Y695zzGxbR62WHDDovAFOJIpxIlOrAvgl8k8z/anTuwsNuWkflaAoWrBog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797076256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mx5OyO5kIwbdm9YurkH0KzY9EyulksV7RXWizmfjCRg=;
	b=wSFmRtNIg0V4k/U7p6QDe/zM0BwIvFY6Fx8JFqJiHMlYvewtN6Luvq9TkIZOqm18IvFd
	 bZz4z9BhRSgeW05lamBGxB1/qeJnTtfRHRxhfk8+s0TgoxWlmUbrTGhUXi4KgOubfxPdv
	 hEtrzsys25NMmwLdB6Yj6tMXKDboBBnAyJmCQSHouzlIhMxpXOjNzjsuS6ELfNuAEbm+q
	 e0UBaX2RfItsg6WA8gRM6C06t3eagRfY2QzZbGYA2rg5xt+nWIdM2fvIvru1zjpmRK9Z8
	 nWMsDSNcePdt0q6rKZb/f1TJy1Wc9F4Si8eIcy/nIxXonQqq7uA/JM/le2bw3RbH5pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PhYKVEzv;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AB18606A31D
	for <git@vger.kernel.org>; Sat, 12 Dec 2026 11:50:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AB18606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PhYKVEzv
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8b2f59de176so1496841b3a.2
        for <git@vger.kernel.org>; Sat, 12 Dec 2026 03:50:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797076255; x=1797681055; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mx5OyO5kIwbdm9YurkH0KzY9EyulksV7RXWizmfjCRg=;
        b=PhYKVEzvjigD+24uwvQUSXpOIkmwZ43a/8bnuNcnMsMir1kfhK6pIVUY3RADvnOsdH
         /JMOU/yrPxyQHs0WrMVpyhED3axtN62psWoDlWq7P5ivluM6WoqbONBMy7rG++B9bC/U
         owzY8jGaESGBuNymLTxe6Rnc4KlYpuoiRBc2yza5oGXt3mVUWTEsElJi5WwNwGRZFtLE
         6LPa+Gu1qzRNMOUzzmSvcqg78jvWZMBizrwpWOaaURGTkWrWWlHjTF32QcZcAwjXJ9pR
         DfoArlEK4xjqSCKwmbYNIW5rTT9Ka+CHf9fk7igXfAFQ18slpjeaEibQCp2cWNx9m3TT
         qkYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797076255; x=1797681055;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mx5OyO5kIwbdm9YurkH0KzY9EyulksV7RXWizmfjCRg=;
        b=iyAEHXrlpOfu/r6hWJ7gu5ZNjkxv3DMA/uJXCfX2UPs4e4smQzMXuPEAw89rbkkFqa
         hweWAAxILbsI90fE3Di7ahHM0HIu1L6x6byGJfiBSJoKWUllp95YqD/YIwvSnrK4kUiw
         G811lEYRdCBCSz1bqM/jIECkfq8tyJ+DOGnRXNiYUK1H3KX/bXvXC98Uzbh1BeReVS5t
         rxppd9OjWzi4TjNISz72tR0A3xNuBfFLA7+jE6rrRL0Sf1ZbRq2V5ndrl+CgrfmtVToj
         LNYqpGn6oYFf556xrEtjMPVrGbIqlpdEX3cfwuPnVzbifBwwGWOE6SH6EUGQ56DHa1yX
         Dqmg==
X-Gm-Message-State: AB4q+uExPkDgX23h/2Fy0jLsaDCDZrNgPI+1lhtg1bTiBYmoWJOk9ijW
	/5T0i/0kS/ip8mp7B7g6439QSg6ik7oIOF/eLpYNu3eD/xmu/uKUkKjD7OokVzPW
X-Gm-Gg: AZFdTZdugGsOh1UNoRdBL7ZDwBbh4TZSzP+BGp0rko3dSbM3OTk9kIS/Q7B7eN7yiZF
	ecyBvKonEeKkVAM+QkUKAoDpFXJhCe4lvthoCaoQgn05s2sxAORtX29M4+/81JQqdOJ1xBB6j0E
	5f/EZpPfK2DfmxWTCctcwlzH5YUuMlDbIW5CQ4zsF/GOFub8vb83TYxrj3BygS4f1Dtbv1Mg2ND
	uBaDPkw9E8sgEqqZG+aWMwohvjD3p8JPHMTpVAMuwatlFfEEBHkY1Eutlw5x4VKHB1yos6dI3Rc
	L/w9QBJ3wqfWLCphHJCy1VYnSCHdCPwMpqYI1g63Hyz5gKGGcUhjbm8PLqExGJIDu2SmdMVcDwW
	LjkNWg0orNPP2PLZa6BBRt51plaUI1dWBAC3rrknOk2nOdK6/KxnQBAMfx3P4ZGNKC6ORKSLwhe
	I75xN00hGfjVgnpfDKhpnrM9NfdeYW4PLTWUTOZR1wKWvypEA0XQi6JjZjKK/7783Y4PRLocvmF
	B2ZZjjbXaKQHbiIYORRyLMO1XafW0QkAOb05i8HPa82zOxJrs+Ygm0q1ACenklP1JWd9nCVX2Yn
	vPM7kKStluasRoiyx9HZRjUSFGrk4MDnc7Ur3Jjowf8d4EgqEQ==
X-Received: by 2002:a05:6a00:23c5:b0:8e1:4716:9386 with SMTP id d2e1a72fcca58-8e9eaea3b0bmr578065b3a.33.1797076255470;
        Sat, 12 Dec 2026 03:50:55 -0800 (PST)
Received: from aeron-host ([103.177.178.109])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea3f8149e0sm133602b3a.0.2026.12.12.03.50.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:50:55 -0800 (PST)
From: Abhishek Agarwal <agab0323@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Jacob Keller <jacob.keller@gmail.com>,
	Adrian Ratiu <adrian.ratiu@collabora.com>
Subject: [PATCH v3 3/4] fetch: reject a negative --jobs
Date: Sat, 12 Dec 2026 17:20:15 +0530
Message-ID: <20261212115016.213564-4-agab0323@gmail.com>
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

"git fetch" starts max_jobs at -1 to mean that "--jobs" was not given,
and both places that use it, fetching from several remotes and
fetching submodules, replace any negative value with "fetch.parallel"
or "submodule.fetchJobs", or with one job when neither is set. So
"--jobs=-1", "--jobs=-5" and the like are accepted without a word,
even though both of those configuration variables reject a negative
value. "git pull" passes "--jobs" on to "git fetch" and behaves the
same way.

Parse the option with OPT__JOBS(), as "git clone" now does, so that a
negative value is rejected while the command line is parsed.

As in "git clone", "--no-jobs" now means one job, and a value with a
'k', 'm' or 'g' suffix is rejected. "--no-jobs" used to mean the same
as "--jobs=0", which "git fetch" takes as one job per CPU since
c39952b925 (fetch: choose a sensible default with --jobs=0 again,
2023-02-20). Say what "--no-jobs" does in the documentation that
git-fetch(1) and git-pull(1) share.

Signed-off-by: Abhishek Agarwal <agab0323@gmail.com>
---
 Documentation/fetch-options.adoc | 2 ++
 builtin/fetch.c                  | 4 ++--
 t/t5514-fetch-multiple.sh        | 8 ++++++++
 t/t5526-fetch-submodules.sh      | 9 +++++++++
 4 files changed, 21 insertions(+), 2 deletions(-)

diff --git a/Documentation/fetch-options.adoc b/Documentation/fetch-options.adoc
index 47dea1de8e..eb93ee6912 100644
--- a/Documentation/fetch-options.adoc
+++ b/Documentation/fetch-options.adoc
@@ -278,9 +278,11 @@ endif::git-pull[]
 
 `-j <n>`::
 `--jobs=<n>`::
+`--no-jobs`::
 	Parallelize all forms of fetching up to _<n>_ jobs at a time.
 +
 A value of 0 will use some reasonable default.
+`--no-jobs` is the same as `--jobs=1`.
 +
 If the `--multiple` option was specified, the different remotes will be fetched
 in parallel. If multiple submodules are fetched, they will be fetched in
diff --git a/builtin/fetch.c b/builtin/fetch.c
index c646bc6698..4ab8488a2a 100644
--- a/builtin/fetch.c
+++ b/builtin/fetch.c
@@ -2620,8 +2620,8 @@ int cmd_fetch(int argc,
 			    N_("fetch all tags and associated objects"), TAGS_SET),
 		OPT_SET_INT('n', NULL, &tags,
 			    N_("do not fetch all tags (--no-tags)"), TAGS_UNSET),
-		OPT_INTEGER('j', "jobs", &max_jobs,
-			    N_("number of submodules fetched in parallel")),
+		OPT__JOBS(&max_jobs,
+			  N_("number of submodules fetched in parallel")),
 		OPT_BOOL(0, "prefetch", &prefetch,
 			 N_("modify the refspec to place all refs within refs/prefetch/")),
 		OPT_BOOL('p', "prune", &prune,
diff --git a/t/t5514-fetch-multiple.sh b/t/t5514-fetch-multiple.sh
index 5d79472c39..85c2da185c 100755
--- a/t/t5514-fetch-multiple.sh
+++ b/t/t5514-fetch-multiple.sh
@@ -227,6 +227,14 @@ test_expect_success 'git fetch --multiple --jobs=0 picks a default' '
 	 git fetch --multiple --jobs=0)
 '
 
+test_expect_success 'git fetch rejects a negative --jobs' '
+	for jobs in -1 -2
+	do
+		test_must_fail git -C test fetch --multiple --jobs=$jobs 2>err &&
+		test_grep "${SQ}--jobs${SQ} cannot be negative" err || return 1
+	done
+'
+
 create_fetch_all_expect () {
 	cat >expect <<-\EOF
 	  one/HEAD -> one/main
diff --git a/t/t5526-fetch-submodules.sh b/t/t5526-fetch-submodules.sh
index 37d7373b36..c14327d0cf 100755
--- a/t/t5526-fetch-submodules.sh
+++ b/t/t5526-fetch-submodules.sh
@@ -743,6 +743,15 @@ test_expect_success 'fetching submodules respects parallel settings' '
 	)
 '
 
+test_expect_success 'fetching submodules with --no-jobs uses one job' '
+	test_when_finished "rm -f downstream/trace.out" &&
+	(
+		cd downstream &&
+		GIT_TRACE=$(pwd)/trace.out git -c submodule.fetchJobs=4 fetch --no-jobs &&
+		test_grep "up to 1 tasks" trace.out
+	)
+'
+
 test_expect_success 'fetching submodule into a broken repository' '
 	# Prepare src and src/sub nested in it
 	git init src &&
-- 
2.56.0

