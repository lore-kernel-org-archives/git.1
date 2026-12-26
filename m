Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798315931;
	b=JObYcrb79mr1eKDoY6nFlhly262dcegPiKVoiI/Yg80FeS+D1x9P1Uj7+3qx3Vwdoerb
	 JfkmwJBt4tGsbOPYYyE5VMIyxptoeRp827eZWAdnh2Ces2cUNki+t98B9/yzHTF7lVG6D
	 rdGz9jGcrcUnqhtVavO/3uMf6QlrT4z3G/N8SxuQnpm3H5tWlxVWL7IsvVpvZBmbO6693
	 kPHxpejt6YUK9SZZ7wMCyDu9n7PJZ8C0563Xd/metugIKgauRYb8ZmbbiGrJE/Bx+Pl9P
	 KeOgnpuqiLj3nNGHEzx8DpsE5YZcqyEzsezx5vdKxQkwBg+lqk6vFmbRouGg8nmrGpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798315931;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2NX7WdFnD1NQhLuL0fUHTICwsQMj2Dc6HfjpNBEXoF8=;
	b=33UHTlMiEAyvnrkwUiWcZ2gsUHr7IFXTpgtXLmhtv20nbVsjiAqQmL5QJCtf1GqlLFnH
	 JZy/Yvr1NFd9qfuoHDnUH1isJhc0mfuEpkoh83UQr7ujDq/7ZYYEy3whiuKUBHfgRO4HK
	 aUGpbn4YeAd45a7Tq5SymTqDnecYOHdsTb3psKNxItycu5KuNf0TGnq85bsJ4frXZaT4E
	 tDCcS2lCmxqMy9cfkQzIB6iTICvCdQYfYJJAAWuvvI41WGjx2WWlSpbabhwfJxPg8N0xA
	 Dp5OpthJN0sXsZdsT2v2g3silTO2nMdeUzrww8Tuz+XcmcE7//irZ1PsG5GpST3QUDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LFJZd35M;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8BD0606A320
	for <git@vger.kernel.org>; Sat, 26 Dec 2026 20:12:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8BD0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LFJZd35M
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b95772f672so4621057b3.3
        for <git@vger.kernel.org>; Sat, 26 Dec 2026 12:12:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798315930; x=1798920730; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2NX7WdFnD1NQhLuL0fUHTICwsQMj2Dc6HfjpNBEXoF8=;
        b=LFJZd35MdBgJrsJ5I0WLLY5OT8K62alAfkPkahPAv4/HHeu079nDxxA5mX1gpI04Qi
         2U/0ImT9cKgvWaqu99RZvpQsBAZHg2KIqV8FyBvM2JVjrzTEtkc2otOkRe16E2zhWJcm
         Jh2xxi23+9LNhUPOJgOH5DtllVTSnrmTQ0l6RvMAiXBdaF3EJrc7MJ3qLjaP3otauhgq
         vvIdm7V7sOizhDYFAdgOmW7NfWkJuXfeaqAOt9Djvlkw/UZGz4xrvhPsOQguGhsEDt9p
         WEm7TFoI50Rizkais9OZJ1pm2g8bub1zcflYdreIGK194siI5qJ7lvCuSrRxNHJQ3hzC
         HjcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798315930; x=1798920730;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2NX7WdFnD1NQhLuL0fUHTICwsQMj2Dc6HfjpNBEXoF8=;
        b=FwS5iQeAtBR4Zac/Jwo2QOF+FQtsVrI13qbivGAMa5q3YIUsn59nvC3tuEcmvXhRMD
         oUzJgGFWyH9o2dJlMbWACmVcE5L+xdcRCjS4arxf0uBrDEhLlvsntkkK/X9iqv/lnzs7
         gycJ+t88m6bowVWkrewySCdTuoMskcN/0welMMpq94x+Ae17+2bomytRjjjhqrGDi9Rr
         WVNM7BK3oBd1Fr9wD65yhFWvml4NNVevjX1y70S75ij0FgJc7DZzgazvDRAmWqJwwuIw
         FmYP1WLp1c85Huo8vMHhLCwd6YYD8TwNhDWc+q09d4wInS2Z1fONgqGU9mYyOoDo6wBe
         sasQ==
X-Gm-Message-State: AB4q+uHrYq4hkqWPj4oSEliMZXoKFL6T7fRSc0TTbGdvMr1wh+kZ5UhZ
	pMUeBo651oGVZo8P2/rgo7aOMfh6enjnjvyRaIZfZeoCZ03wZHEPRiwkyHo6JnGv
X-Gm-Gg: AZFdTZdv9cUco3NxgLVw0yXMUK8mPQctggVQ27U/sZsAs6k8iM9T0lqgut3+Od+4fvW
	z1bQMgsOtAEdf296pYHB9uEQMGXb9Bqn+UF3kIo0A43yaS067zLo9P7NkGpl6QonWsfqBxqqw+a
	3UqdiWyv2HXlYNkffRginU7WTPPfwpMDTPatT2Vcb3G9/oD+J1YoLLr6XoeMmdWQWTZz1/OTjf4
	ncVKFVSWdXQToCFHj5HhJoVE01QAJfwGJso9B+eUOTKhutIuiSoZsXtSTF8rN2al4lJ2KDQsifu
	GpKNc1/723U9blXmnrhBRn7sOMRz1PPfE1qrI1K29THqKzz+yc80uDyeHWpsxPyOgvAEmy5HZ4/
	Pjva2HSmk42gj4C+FexUfoMqvBpwLSqOb/5STNNuPUeVMvpfl89W1Hc9AL5g+MTW2RBvqZ8hCjq
	JMlpUEeVVA/z6oGGPNOWZ11Agci9wH01DEoiYn1ALccNpx23g87DkwLpuSGscnk9pwRgnd7Bl0R
	5tphl5QVDvhaapHgySISeIdpQrhZYRY6fKn1ynyTHwF5RmXu/OUxrkp9VtoXIcXxCugXvLE84na
	1fSn+s/Ac4gWTGagwXmUCDvHsrZMTVw08CF29VlTQ37/9ThwC9Yh63KR9U6V2cEhPd9nEt3JxCQ
	XxAW/EP8wyJ+UY4txtK3jMQSlUi1pqZ9ikUTayF7Mhgi5W84OMBb4tAhg87j31jY+2JYzUhbFLg
	==
X-Received: by 2002:a05:690c:c0cd:20b0:8b8:e3b7:1b00 with SMTP id 00721157ae682-8b9191f144emr40596097b3.15.1798315929715;
        Sat, 26 Dec 2026 12:12:09 -0800 (PST)
Received: from merguez.lyrebird-fence.ts.net ([2605:a601:9d46:600::9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8eea7dddbsm96074697b3.22.2026.12.26.12.12.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:12:08 -0800 (PST)
From: "D. Ben Knoble" <ben.knoble@gmail.com>
To: git@vger.kernel.org
Cc: "D. Ben Knoble" <ben.knoble@gmail.com>,
	Patrick Steinhardt <ps@pks.im>,
	Junio C Hamano <gitster@pobox.com>,
	Han Jiang <jhcarl0814@gmail.com>
Subject: [PATCH 3/3] remote: rename prefetch refs with corresponding remote
Date: Sat, 26 Dec 2026 15:11:26 -0500
Message-ID: <3fd958dbe133c1101192ab93c371de0d0d282375.1798315775.git.ben.knoble@gmail.com>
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

Consider a repository with remote "origin" and maintenance enabled,
specifically the prefetch task: when the user renames that remote with
(e.g.)

    git remote rename origin upstream

the prefetch refs at refs/prefetch/remotes/origin still exist.
Subsequent prefetches will create refs/prefetch/remotes/upstream anew,
but the old refs take up space and create clutter with no discernible
benefit. And if no subsequent prefetch ever happens, the user may be
surprised to find that no prefetch refs are available in the expected
place: if they've forgotten about the rename or if they've added a new
origin remote, they may not even notice that
refs/prefetch/remotes/origin has the data they want.

Rename the prefetch refs for the remote alongside the usual
refs/remotes renames using all the same machinery with different prefix
filters.

Signed-off-by: D. Ben Knoble <ben.knoble@gmail.com>
---
 builtin/remote.c       | 14 ++++++++++++++
 t/t7900-maintenance.sh |  5 +++++
 2 files changed, 19 insertions(+)

diff --git a/builtin/remote.c b/builtin/remote.c
index f1b7c9eda0..fec6cb6236 100644
--- a/builtin/remote.c
+++ b/builtin/remote.c
@@ -938,6 +938,20 @@ static int mv(int argc, const char **argv, const char *prefix,
 		rename.namespace = ref_namespace[NAMESPACE_REMOTE_REFS].ref;
 		rename_refs(&rename, &opts);
 
+		strbuf_reset(&buf);
+		strbuf_addstr(&buf, ref_namespace[NAMESPACE_PREFETCH].ref);
+		strbuf_addstr(&buf, "remotes/");
+		strbuf_reset(&buf2);
+		strbuf_addbuf(&buf2, &buf);
+		strbuf_addf(&buf, "%s/", rename.old_name);
+		/*
+		 * buf2 = refs/prefetch/remotes/
+		 * buf  = ^^^^^^^ buf2 ^^^^^^^^^ + $old_name/
+		 * */
+		opts.prefix = buf.buf;
+		rename.namespace = buf2.buf;
+		rename_refs(&rename, &opts);
+
 		result = ref_transaction_prepare(rename.transaction, &err);
 		if (result < 0) {
 			error("renaming remote references failed: %s", err.buf);
diff --git a/t/t7900-maintenance.sh b/t/t7900-maintenance.sh
index 9d610a29fe..9041a24bd2 100755
--- a/t/t7900-maintenance.sh
+++ b/t/t7900-maintenance.sh
@@ -348,6 +348,11 @@ test_systemd_analyze_verify () {
 	test_subcommand git fetch remote2 $fetchargs <skip-remote1.txt
 '
 
+test_expect_success 'remote rename handles prefetch refs' '
+	git remote rename remote1 remote3 &&
+	test_cmp_rev refs/remotes/remote3/one refs/prefetch/remotes/remote3/one
+'
+
 test_expect_success 'loose-objects task' '
 	# Repack everything so we know the state of the object dir
 	git repack -adk &&
-- 
2.98.0.316.g4bc28cfb24.dirty

