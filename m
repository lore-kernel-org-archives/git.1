Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797076259;
	b=4tbiIEThNbBF5EuVjhwI83iYgZNEnaBPIpRzzJ2KCXWoWyl3V8y2WgcLBPwa66XdN8jl
	 s+e1PQfIj28sNKqMy/h3j4mKfLTIPPCLc7MlrDiqR+5eLKmEBrF7Mtb7/a2IEZqo9+bcu
	 F98+ESdYMz6L+cGoyuJV8JUCl+05+f8h1WSQEMmEymS1rO9dNLBSjjiBqdM+7ZZ4KuYyf
	 z2XXUTqHGrtEtBVyO0kW0NUFpd77gZjKbsf4eMkGL+3Erj2txRwMwpvfr/bSvI6fj2hLH
	 X8sTQtEzxZABS9ZOspIHZJ7xUfd1Ux9B9pwVUJnXzicSmc0yR2BWquMpQRR5OqOYqoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797076259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LhTekiAxifKe44UA5xaFR/QLpQ1dT+wozJf7U/9IJGs=;
	b=gq/QYYgjXEajnGAFTf6G3/8jgYkEEnQt8pFmESN7QOB5p8YN94M4jqkSGk4w/khMYYi6
	 F/5rPkf8NYsx2wQ2WLaN/mXD4sbdc64s9DxjIsGW/ZorFdV+luyXRtYO70xEvW1Kiokkj
	 3ab3qQOj0jHMfKAwnTjotzSPApJr2Z311C7viTTEn60t+Ja3Mx0YCd2LtMNV3GenTqiaL
	 osiikK+qxWQPeuiNFXgflHuq4j0H1f5K9aFGtNKPFDYH3NMqc4ppi/Uu2vOVfigo1yhYB
	 i1j1I1nCsAkfuyuPkEJtoRv4GCZEPK9XB2tLQAq/YvOpQjUchuoeM+sPBypjD0DYQQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tvmogM4i;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74860606A31D
	for <git@vger.kernel.org>; Sat, 12 Dec 2026 11:50:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74860606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tvmogM4i
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so924480b3a.0
        for <git@vger.kernel.org>; Sat, 12 Dec 2026 03:50:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797076259; x=1797681059; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LhTekiAxifKe44UA5xaFR/QLpQ1dT+wozJf7U/9IJGs=;
        b=tvmogM4iSvmadie2olEz2HFXPVQfw2ZemWfmTZ6Nq/N9GOpo4/JR4JQZ/zVTzw5gut
         OQZ+DnnvUxz9xVPhu/hHa4dtxEbAnJ+U4cXNforxWTUJ2xfxmOa/n+Ji3nj69fWK+WTF
         Ba3esY0D0/jkaG9vMDI5hJonDdFx5WsJFvvBWkY6DzJc3FrUhkWNKOkB3vwdcPv2ifls
         MaZDCBSyYLKBWzOkcKn+V7m64mBHXJjvTPUXX2n8W4T3wBeHcir3CmPu9hX7mGpIKEfa
         TJmqmYxJXkxuk8ABSDsU297oDxNthjLlqx7QzYby3PQt2hcjuYYgRhGMAAOsIOn9qdTQ
         E//Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797076259; x=1797681059;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LhTekiAxifKe44UA5xaFR/QLpQ1dT+wozJf7U/9IJGs=;
        b=DqxnTk3j4DILTGN7k49VaMq+VdPEe9+fWNHHb8ckdF7qz/XcSds6F2MvrQyFqlzw7T
         emDz96ab14hPjYw/UNioMDKV6nScxY5u8JBTz2NF7NCWXyjRK7e8xrH7u5SkdwmDkmGN
         ITfauRTpGXO8xvLRgTI0yu2kiJnUDA5nCktb4FB9RGDxGKoVzFWSvPK90gs55kUMqlHG
         mO71539rVACMRWUaEQJf8vlkTwvouSajeNDbXrJ78vBRQ8HsG4Kj9yz+BFTnx1WIsSn5
         9kZEwziLtNfUZ3k0jOb0qJl6G50HxLXuywDMK62ZT6N2w4JOsMCmnlZh7yuYvBSq8/E/
         7hcA==
X-Gm-Message-State: AB4q+uGk67VZK/gd4uO7n626vZ7mhVQeDuj523j1OW62+NR0ITF3n65S
	EvSwiLdPohygNVltCnO/01mZO6Cpi5LOZL2JQyWHYm5t7bkCE8ZubP31FkGsgB6d
X-Gm-Gg: AZFdTZcKnV1/9CeTyZeLvqX/X2ccofMB6+9YGukvsPy9B7nHvdcrXF/7XLyH2IsmJPV
	5IBNl7LvVAz+hpLW34kixL6zcvrCwoQ0PCJCySyQv/xCws2cHyvbx7khhD1JHG9TYuSQll5i5/Z
	7M5mlgYFWvcBHr8ID/YfahSCWkWqsdzxV7lNpenLnjjzIzrzGR2weLM8qlbKiUvYjMvkDkB2Oic
	h6keFI+GxGVPKFISg7JouKXusE2suUxJBnKQUvbShXDR0SCuaPx8lGMgSZu/TTeqF7OPSFBpJwb
	Saic/i49d+WCwko7QLt+6KAJscFjXUj70tmfPBQeYtCmt21QQ9nG20g8fquotCLHIh7DC60a8DR
	FG/R8ZjNgAB0//qbDSRpd6Fx4A3iO5RJ/n5ZcLOC6qFoG7+gPkltV3+f3BdoZyKyflJR67w+rkQ
	IrDOOLqHz0kOetRO7wGVSksqp4KRgDO+YTraYdRe2JmBW4Vjd6N5x7DpREplrJ/fl8kkT11M6Wh
	QvmbYpgrogq5Ih0NesE8rp2jZ9UBRlPAnsr1RtNan2dIh1/80KSrovlhfAOFL/nC6tnkKBB6RYt
	gXevw0RPn+HxLlMV+u86fnoW3LhUgjw1WKAkr7OPUfP5AmiaCA==
X-Received: by 2002:a05:6a00:1f04:b0:89f:37a0:b2cb with SMTP id d2e1a72fcca58-8e9eb78885dmr584821b3a.49.1797076258732;
        Sat, 12 Dec 2026 03:50:58 -0800 (PST)
Received: from aeron-host ([103.177.178.109])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea3f8149e0sm133602b3a.0.2026.12.12.03.50.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:50:58 -0800 (PST)
From: Abhishek Agarwal <agab0323@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Jacob Keller <jacob.keller@gmail.com>,
	Adrian Ratiu <adrian.ratiu@collabora.com>
Subject: [PATCH v3 4/4] submodule--helper: use OPT__JOBS() for "update --jobs"
Date: Sat, 12 Dec 2026 17:20:16 +0530
Message-ID: <20261212115016.213564-5-agab0323@gmail.com>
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

"git submodule update --jobs" is parsed with OPT_INTEGER(), and a
negative value is rejected after parse_options() has returned. Parse
it with OPT__JOBS() instead, like "git clone" and "git fetch" now do,
so that the check happens while the command line is parsed.

The message for a negative value stays the same, except that it now
starts with "error:" instead of "fatal:", and git exits with 129
instead of 128, as for other mistakes on the command line. A value
that is not a number, or that has a 'k', 'm' or 'g' suffix, is now
rejected with the "invalid value for" message, as in "git clone" and
"git fetch". "--no-jobs" now means one job here, too, but users do not
see that, as git-submodule.sh does not accept "--no-jobs" and
"git clone" passes a number.

The check after parsing can go: "submodule.fetchJobs", which is read
before the command line is parsed, cannot give a negative value
either, as parse_submodule_fetchjobs() dies on one.

Signed-off-by: Abhishek Agarwal <agab0323@gmail.com>
---
 builtin/submodule--helper.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/builtin/submodule--helper.c b/builtin/submodule--helper.c
index e06a724ad9..d77d11329c 100644
--- a/builtin/submodule--helper.c
+++ b/builtin/submodule--helper.c
@@ -3050,8 +3050,7 @@ static int module_update(int argc, const char **argv, const char *prefix,
 		OPT_INTEGER(0, "depth", &opt.depth,
 			   N_("create a shallow clone truncated to the "
 			      "specified number of revisions")),
-		OPT_INTEGER('j', "jobs", &opt.max_jobs,
-			    N_("parallel jobs")),
+		OPT__JOBS(&opt.max_jobs, N_("parallel jobs")),
 		OPT_BOOL(0, "recommend-shallow", &opt.recommend_shallow,
 			    N_("whether the initial clone should follow the shallow recommendation")),
 		OPT__QUIET(&opt.quiet, N_("don't print cloning progress")),
@@ -3080,8 +3079,6 @@ static int module_update(int argc, const char **argv, const char *prefix,
 	argc = parse_options(argc, argv, prefix, module_update_options,
 			     git_submodule_helper_usage, 0);
 
-	if (opt.max_jobs < 0)
-		die(_("'%s' cannot be negative"), "--jobs");
 	if (!opt.max_jobs)
 		opt.max_jobs = online_cpus();
 
-- 
2.56.0

