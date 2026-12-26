Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798315924;
	b=tjAZauhHuZRs16zR8TtimEEr6Dhu/Gnybp7ZIC9m7PWTWWW42+CoEAXx5DaejY85AhRI
	 0uWWHVArC+b9ha4CZFnDEGk4WSD3V3jVsgXvu0Br3ac5506Pti6+j/F11mLkAJP1v9OiI
	 qibfukpLe6Og12qhnYNfGzbHc34fIvi7IK8W0yjzQZNLcFLs5SByB8AiLagaJHfvX8YAT
	 Tgrqx2CYSDANV80JEEF3TBhoZvPBObafJI+PMbcsxA0GB4a9Ugt/O9s9lG10bg8mla66N
	 P76JcBal5wJYVbmY1N1RWokTGPRORqmF7es/BzjNtG+U2DWxYiLsaXo/Ip/jt4185mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798315924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=A+PIkPGcxsS86j1dqPpyBQ9ZD5r+GgDUBTKIjvjh4f8=;
	b=yHgirwNzjDVaL4YKPZ6DR/VoB6DZyTaxyW+LNAC/V1kyicL0bFq+HdYKcDKjFzcX61gz
	 nTIWnvYNqcOslDs3kufsRC85DheXToSOarwVPImNhNPUIus8OyeBCqJS0Ml95hfyhI6Iw
	 sh+L4hGfi5alUFrdjWzeZVfON4SjlFzN5Opvi550f/TO86fPrkR11sODFcl6s9aZXwSof
	 uBXFCm5C6mr2AHu0ij2tdx4H1JI3u2Hegmp8NG5trILIzoijG6loK/+7ruBzQU+3YLAwT
	 CjaLdFD86iT2M+raJYXG1Atq77ml3PcVE+hlo9J0Zz5VHdcrwu89sP/NX+8Pby5cmQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qtaorWsd;
	arc=none smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53406606A31A
	for <git@vger.kernel.org>; Sat, 26 Dec 2026 20:12:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53406606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qtaorWsd
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b9149a795dso35983187b3.0
        for <git@vger.kernel.org>; Sat, 26 Dec 2026 12:12:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798315923; x=1798920723; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A+PIkPGcxsS86j1dqPpyBQ9ZD5r+GgDUBTKIjvjh4f8=;
        b=qtaorWsd9VEizo8E7VLWVNUQlAoHutcLlkGlSR7R8rn+Dxppke/QXhaOzaEj/uDc9C
         mm620b0xH8BV0yA1onwEZTYogRuBVI48F+xr6/fZiqRWawmTWsOdDV5JuRZr7/Sajt1w
         k90v3064aYQAMqQC0gZK51YLg/7OWlWOel5vYZCEo3yZZ49NTHj274EHyRCtpoRtcAYV
         eqdf+RqHMuiXNGrzfOXmmnBrOmWQZL04+RWT7tpVjT88XxHK9wOwrDVvaFUKuX/kHHCW
         NozR7J0bmyqGtrrQYlMQNKCEX+junuOe4OEdbRtchX/MSOFNqW+fc1z8jTMfE6luWr72
         IZ6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798315923; x=1798920723;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A+PIkPGcxsS86j1dqPpyBQ9ZD5r+GgDUBTKIjvjh4f8=;
        b=W8ENS14mtI9u3zJ1nYat/BxRjzBeOr9cAccqG9efyxGhljJdm1RfFEeizou+c7xMtF
         OHfIjokgzFM9kMAZDO7XX/rGoh+wHUUjeiCuu2EPIq1rfjhzYfmU1ZsiXVhbguII9FlT
         8LhGj9pk3txWOVQFLfnMSKOOT89CeYe2HgUwrftvT0J7ANmQcKFIPySabDYx72Kl/Jv6
         +9Elq5Ah7rIyvyfUo5fOO4mUeHzo1Hh8XTThU1qfvDxliZwm0ALiAzM1fXxy+XtlimOR
         9p3UjB45OzcdN8GL/uryutAzYjQHtWY8UguLsZIyze+IObqjSAN1kfd/+ukzOIRNN9uH
         InJw==
X-Gm-Message-State: AB4q+uHBhdyWiL+XkLQfeVtgKWfMx2d0iFG/RhqVz78OcyuCJ22McrKp
	+fnJZTTKRrCXC4nsrbAm3wf6av0NJY1GjHqJQhxnqm8MbWE7aVceHJGiXJEyvnKF
X-Gm-Gg: AZFdTZdlhJC/El3wlpV8karDK9StvioSDtGf1FwzcHfbLCNNHqvzHHDo/crVqY+EVU4
	l0q9VyS9sGwFsox5kQCC728GiuavFrfNhy/qNVtPA2vpGa7aJgh62nYOG34M7DdKer/7Pn1DScN
	YERavRCu8LuOiSw2w96olU53h7KBT8SJoCmREdx1SgPNdFIEnDF97UPUlDVBVAhqC/nTete6/W7
	xJoTnO5LNoXMB1xGe86XR+AfPKMYyFZQypkOh6RSjmSAU6dg07w+yyyF69u3lNrNxyDVrgzx+vM
	zp+gVuEglD93lXpDOuhrWLhcND+7Rj7IN9nPdLxbd0vz2JpnHtTS58Ay2P4NKIsGE3fhz1MrWAc
	cgnIyiMa/jRTB7fpXTwN6QWxAE2QbK25JGOFjpM5kp56+71QDagXyk2cSA6ir1ku4GQ0KO8W3y9
	fl7A0Wvd9wP5GSxP+Tu6FOTNpCY+rbwzeHSkn7L5yj/AJWY51ddjwlpLkmwywr3UoxrFBgTwm9n
	woB7/GW2ZJ1ZUvzSb0QBMlj0AToP3UDJ29CJqD26YCyEmrX//e8yhmv770SxKj0IG65n/ORoWED
	JuwJUKTSp9WQczAkht3LDVfTvZx8tHONTIPFdlojK8E6lOc+8EVbhF46z5eP/D1HfO5C/M42t+s
	B9tMTKElXA5AqFeoi+1LGtd6ilPh+vCGhyr0zwRIIV8vlYYRvfL1pVOj1kUWHahtwQAscF+iJCQ
	==
X-Received: by 2002:a05:690c:60c6:b0:8b9:5871:7b3b with SMTP id 00721157ae682-8b958717d5dmr9831557b3.15.1798315923395;
        Sat, 26 Dec 2026 12:12:03 -0800 (PST)
Received: from merguez.lyrebird-fence.ts.net ([2605:a601:9d46:600::9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8eea7dddbsm96074697b3.22.2026.12.26.12.12.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:12:03 -0800 (PST)
From: "D. Ben Knoble" <ben.knoble@gmail.com>
To: git@vger.kernel.org
Cc: "D. Ben Knoble" <ben.knoble@gmail.com>,
	Han Jiang <jhcarl0814@gmail.com>,
	Patrick Steinhardt <ps@pks.im>,
	Junio C Hamano <gitster@pobox.com>
Subject: [PATCH 2/3] remote: rename refs relative to a dynamic prefix
Date: Sat, 26 Dec 2026 15:11:25 -0500
Message-ID: <3586ee37e7462aff13c9387b5200c77f2114cc94.1798315775.git.ben.knoble@gmail.com>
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

When computing the renamed ref, we take the existing refname (e.g.,
refs/remotes/old) and splice in the new name (e.g., new) starting from
the "refs/remotes/" prefix.

A future commit will rename refs outside the refs/remotes/ namespace,
though, so adapt the rename machinery to specify a prefix from which to
start. Make the only caller pass "refs/remotes/", so there's no behavior
change.

Signed-off-by: D. Ben Knoble <ben.knoble@gmail.com>
---
 builtin/remote.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/builtin/remote.c b/builtin/remote.c
index a2b275e7a1..f1b7c9eda0 100644
--- a/builtin/remote.c
+++ b/builtin/remote.c
@@ -608,6 +608,7 @@ static int add_branch_for_removal(const struct reference *ref, void *cb_data)
 }
 
 struct rename_info {
+	const char *namespace;
 	const char *old_name;
 	const char *new_name;
 	struct ref_transaction *transaction;
@@ -623,7 +624,7 @@ static void compute_renamed_ref(struct rename_info *rename,
 {
 	strbuf_reset(out);
 	strbuf_addstr(out, refname);
-	strbuf_splice(out, strlen("refs/remotes/"), strlen(rename->old_name),
+	strbuf_splice(out, strlen(rename->namespace), strlen(rename->old_name),
 		      rename->new_name, strlen(rename->new_name));
 }
 
@@ -934,6 +935,7 @@ static int mv(int argc, const char **argv, const char *prefix,
 		strbuf_reset(&buf);
 		strbuf_addf(&buf, "refs/remotes/%s/", rename.old_name);
 		opts.prefix = buf.buf;
+		rename.namespace = ref_namespace[NAMESPACE_REMOTE_REFS].ref;
 		rename_refs(&rename, &opts);
 
 		result = ref_transaction_prepare(rename.transaction, &err);
-- 
2.98.0.316.g4bc28cfb24.dirty

