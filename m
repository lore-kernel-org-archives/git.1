Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798315921;
	b=KtAsLQPo0mVx1dRLXtr+T03tYYBwJs2uQ2sZ8wpXy5JGTmvnhnPf4Bx1WOBu9apYZzEa
	 iSatpmj9ObZxntkiQsLu9cyYqnxGYGIufZIpFiw397mTQ2aKEeuPyPVwFYyxOZoyX7t4k
	 y6nzcqClLEyYAXwDQDSDqp45FMGJya+OUInooNF8Pmconiguqd1EuB9H+YeSTRK7kQZi8
	 vNZ3FRoGNFYS89NF577D9dtRECKendBMFD/VkZQtZ9xB9vNxmzsrgrpu4a8XE8WcfjkK8
	 HS0yt6KhedxpxxteVpdEZSjGhdPQBQv0WdgGww0fSCwkqP9fUY4w7wxnNOmXKcdLW6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798315921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tReZ1bIGDNt98Cf+lwze9vyslAuhr0EuRcnpKtqlpFc=;
	b=R9fhWLL7pSoQBL6O+gkEs0aJgJ8+nIsOP8DtG52ibuXlsVJaELXOTOt1jH4g1gvPvQJw
	 e/yyhS80WMcwR38PCd5nbYS/kp1X3FOQSRiJwnNHPQgydEiEvM8jC2K7vFFqvymUE27Ia
	 nUn7+vX8SmcRpdA/lJcv2MH5zve4sNG5DOpBaFnaWN5XmUkqUagj4xgLwxCp9d4N4jofs
	 sRmyYoaVzzzajcYoMNtG1QeYU57llUpbs0icGbUd7fCgA1JdJVMy0vz28a7GrWCZFwwK9
	 0ImVawHDHYi8MKSePKRvnTx1if8J9oQcGaMFZJvgvNtlFHr0bv7t7YjCHbO3U7wjwuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gxtma9WT;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE419606A31A
	for <git@vger.kernel.org>; Sat, 26 Dec 2026 20:12:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE419606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gxtma9WT
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b92245c36dso30440747b3.3
        for <git@vger.kernel.org>; Sat, 26 Dec 2026 12:12:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798315920; x=1798920720; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tReZ1bIGDNt98Cf+lwze9vyslAuhr0EuRcnpKtqlpFc=;
        b=Gxtma9WTlzpT2h9yBITleHYqLFCQHOdq3w9SGnSEGqu0tUhLpTGSaT78AsxtxyV2sZ
         8c6t1D/6XmdQNFqd7qe/kqr+MWSv2FkPd3BKjdKUorHmuavY7jqpDyFYX4PfBmJKoIJP
         Z3QxITtye1wB2lwkWkOKHMlh2IixFRLs5J/0LlrrorOsYPVjK7WVaquNXP+jb4gvmagR
         8lK8O6dBvACShoIjEdAxSvRPxLWGdaGC5fW8mTkcGEYYv3pcGc1DZHxznHQ7OHBDhbcO
         MH4q1stDhSkQuFoqwtsI410Ojlvr1/9AlsyFpBbYs7tiXkOB/LAhEDAJjAiBZPNNVPUV
         CcRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798315920; x=1798920720;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tReZ1bIGDNt98Cf+lwze9vyslAuhr0EuRcnpKtqlpFc=;
        b=BtKsYCosv2KDsL/8GxmyLP6h0ROUF2fKOJu9yGc9M4rcm5QsEcyIz2OIMCdDr9/XdJ
         H6Sd+0Qr6XeNObqeVAprsc0OpBbyGTBj/S/NQSvXvQ06jiek7js1ULsv3EgaecdlFg0+
         SoTyGBnwSiL15MU9i8ulvbR441CZDWocAcYopEae+7n5MdN1PiZNIL53Mj7kMb77PX9D
         8UswzvLUzyu6F5EDyysKLh8KIRbc/HUm9jbq2zkEKluDFB8xKLF0SpeAoJ++NApEhcdy
         cMNe7/PT+WWXSoOkBsv3rp5O2MVELfSQD/BvVDbb96Xr+/tvnzRXJsN3JKBCBmoQpD6c
         9pYg==
X-Gm-Message-State: AB4q+uF/IhPajFfq6ji97RFNLH/3lyoDe5PzXRHIlB7oP8DECIVaYbRW
	fV1K0fxG2RmVRCb5PSHmOVZE2OAKarIS3yb9ymDPs9rEwQQITvNxs9fmtIheeEYG
X-Gm-Gg: AZFdTZf/JLODvNNXkl/DMv9JXaR94e17Pla/rGaBR09s20vzsEmS02G8ahxjMPqBTfg
	j8HopAFgJHecXNH92oaEqywKYwTze2Rdv2EQY33XAsjbuu3tJRmDyGP81aoMsCfgegQEzKRaKUr
	k9Qu2VNifnxHJX6dX5F+uvOF1sYgGtN5z7CLnPnQ7yKzwRtwmtqiEMV2Se1uKXm7BTVU1QRYatO
	oBTbZrah6jZipinXQYrAsgQm0SWZh6nNpohBU3RJUhZvflFHGE/19JDN7WkQtYwdnR2xYbM1GX7
	BvpYAmH3MngBLFmZmPNN8RUiJjSf5+/cNnBt4PNDR1gwfWmMKlShDeRF7c7uUYWMNjswpWFy/kt
	nI3X3u22Mr7Bet1fq5NAhRyjuk7gQqjwJ6cZoMVQEq0jK8ymBSllfQaznWaMZ5J+j/4l0oE8HLL
	P4Jd6bbhRjhtwi/1pyucFeI5HmDwXKlwoveYXqRay7VJ8isY/XjnPTgoGD85+LbiPldYlU+feo0
	DJyO762h6U0JUSBJA4fgYM+eo+wxNQyg+VMPX6ECOk2NXjv0MyezAFir1QNUxVJvptF/7ojZgnx
	ojt3PS9wAYY95gP+7+/TCD6uAYiKRynK/yJLya4LYmcHaxKanlP7mkZojkWsLJXC12DK3vf6NnQ
	cwFBnCYxTFspPQ8kM0oh5zjZ1b6Zt5bVS1elw0F+jt3HJ2Y2UZavyxfVAtiC92Ef7FygAPmzR
X-Received: by 2002:a05:690c:5809:b0:8b9:1ed5:8e41 with SMTP id 00721157ae682-8b91ed58f28mr36446317b3.68.1798315919957;
        Sat, 26 Dec 2026 12:11:59 -0800 (PST)
Received: from merguez.lyrebird-fence.ts.net ([2605:a601:9d46:600::9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8eea7dddbsm96074697b3.22.2026.12.26.12.11.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:11:59 -0800 (PST)
From: "D. Ben Knoble" <ben.knoble@gmail.com>
To: git@vger.kernel.org
Cc: "D. Ben Knoble" <ben.knoble@gmail.com>,
	Han Jiang <jhcarl0814@gmail.com>,
	Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>
Subject: [PATCH 1/3] remote: extract rename_refs helper
Date: Sat, 26 Dec 2026 15:11:24 -0500
Message-ID: <886e692ee62db51725114a0bdd987c8a5127aebc.1798315775.git.ben.knoble@gmail.com>
X-Mailer: git-send-email 2.98.0.316.g4bc28cfb24.dirty
In-Reply-To: <cover.1798315775.git.ben.knoble@gmail.com>
References: <cover.1798315775.git.ben.knoble@gmail.com>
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

A future commit will rename more than just refs/remotes refs, so
let's make it easy to trigger multiple renames with centralized error
reporting.

Signed-off-by: D. Ben Knoble <ben.knoble@gmail.com>
---
 builtin/remote.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/builtin/remote.c b/builtin/remote.c
index fb7e5b114f..a2b275e7a1 100644
--- a/builtin/remote.c
+++ b/builtin/remote.c
@@ -759,6 +759,13 @@ static int rename_one_ref(const struct reference *ref, void *cb_data)
 	return error;
 }
 
+static void rename_refs(struct rename_info *rename,
+		       struct refs_for_each_ref_options *opts) {
+	if (refs_for_each_ref_ext(get_main_ref_store(the_repository),
+				  rename_one_ref, rename, opts) < 0)
+		die(_("queueing remote ref renames failed: %s"), rename->err->buf);
+}
+
 static int migrate_file(struct remote *remote)
 {
 	struct strbuf buf = STRBUF_INIT;
@@ -927,11 +934,7 @@ static int mv(int argc, const char **argv, const char *prefix,
 		strbuf_reset(&buf);
 		strbuf_addf(&buf, "refs/remotes/%s/", rename.old_name);
 		opts.prefix = buf.buf;
-
-		result = refs_for_each_ref_ext(get_main_ref_store(the_repository),
-					       rename_one_ref, &rename, &opts);
-		if (result < 0)
-			die(_("queueing remote ref renames failed: %s"), rename.err->buf);
+		rename_refs(&rename, &opts);
 
 		result = ref_transaction_prepare(rename.transaction, &err);
 		if (result < 0) {
-- 
2.98.0.316.g4bc28cfb24.dirty

