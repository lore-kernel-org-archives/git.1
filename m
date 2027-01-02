Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798902918;
	b=iPYKdEjdE4wknpEj1Gr01eUf4lciY3qptsnoeWewU1LQogb2L0HplWyAbvV5hjdZbBIs
	 fn1RapFfG7DakRfHgpTbaeDotWJyQG+X0jxI/eWi527X3M3zqf6hS1BltegeILd5qU7Wg
	 BI1kWtnRanLnDesRdU3FtsnzZVYGYrRnQSbmc2vgBsm9/LGpoNnOgzLZ0yRjOl4YjAknh
	 0z3TsR5WPkz1IVI1POu4W5btTuL/mnesTk+nAZugkQ7qNFhUrtxUcbUjIX3kTN88E0Qrj
	 5B+jKn2u860jW0eJgk2nGfuLnTdhrY2okOfLae+4zwHvzWy7WIcvlqs/bPOK5JA1yBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798902918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=z7ZweuiNFyhhJof3Y1vR4DD0CemSPAax6mkynNk9Ge0=;
	b=xC1uYeTbUWsSlxA86TiJwNU4zpnzqoJ6DFgDrK2MIyo8jiRYSz7fo5LaDkGTQATiehQ2
	 aml3MSmaij5hS9Hg6cP5o7zTr7Ztz1xf0iy7Ajiy7OaoevCpc6D+ZMGoaH8QXJ5ydLsLl
	 Fn9wqY7xeYTzZEQolUx5xoItY302pPOWHBBBo7dwFoI35F7HjSrgtIJYncxWwa5PDgaZy
	 /NxEOQR7G8NARCq0vZ5OP7U62X0fZ3lTXPBbpW8KINX/EBqMoSyqAqWiSBRTPUT5zlIdM
	 BtWFDMk3sIlgW6S74g0dewf+nNwYc18DSzfp6bA8km4p2SmHyPZ/K6eMkBqVGbQL8iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ymZeX+KZ;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14293606A685
	for <git@vger.kernel.org>; Sat,  2 Jan 2027 15:15:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14293606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ymZeX+KZ
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a2a394335so12575031eec.1
        for <git@vger.kernel.org>; Sat, 02 Jan 2027 07:15:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798902917; x=1799507717; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=z7ZweuiNFyhhJof3Y1vR4DD0CemSPAax6mkynNk9Ge0=;
        b=ymZeX+KZufKWCYimzQ+qgIZYCV1xkmTwzrjq786g5Fd1TxAK97ApIa9cjK0ovDZp+h
         358B/PYL0TKrSFXjTR5biRTLdOIafMgWCo9BTINQWFvVooh2FrZS+aD+UgDK8Eco0BDf
         fJ4k06O15s9hlIMXEaUPh77hGaMs3XuBerzXGBGLp+H6ZFYEEtk+6LtJr3+qcuryPr3S
         s8vvov/asXvCwozYnwHopQQ6t8cW38xjtODhv5cO8bcOSJkLR1zp+ZtuzEpjWl6QsxiP
         VHyNgt/wiLe2IH6eoiIPrr06kDfo210wIQtcLhWlo9nBqTSTZaLFpvqfVtIShzefq7B+
         FwwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798902917; x=1799507717;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z7ZweuiNFyhhJof3Y1vR4DD0CemSPAax6mkynNk9Ge0=;
        b=y0MqOoF/fEw6uVS8CR2PuE3+l1Z2pWy8bN4ALMAB4qfS7kvB7cErSYo2g7UurmeQOU
         96PKK7xjmX5KYzEkXBNkUfpEpNFIqSGYC0iuErIN/FFrTwkErJU4dI/weAAaHIt+faQ5
         EsoXR8SjYcisVQG8CApWqe07CN4sQqsiP+9kSkvOGat8WZVuOSxUD0547dAMoX6S8hjj
         VmQmLgD5gvIorpxXTcKPvBkvJu3fqzSvpdGGWBUAP/8MGAvMr3YM8qktoWO4bS1Ut2mv
         0ZbyIMEJSdRSJPDRIvVFiNfLBSrEkRxKlHMOP2xWImyiMGDO1tDkxHoDwQyZ+GEjlz1x
         0w/g==
X-Gm-Message-State: AB4q+uFs0Zy/RCienm6oYu7J03Q3CB2KWfQBHjLMa+rBCNDB2sAk1k0E
	B+59xEpDU1stILLpWRC34IVoYlrXhMCWv4llPE4cUcvhe8SfslOa9blxSRZvJA==
X-Gm-Gg: AZFdTZfgb9WLHK744gc5c7WuoT7BKKoMjFycfVlHRqMkBocdQkJuRjKeJHvegfLW29X
	7VeeJ6Qv5GSHJZrrijdVy/CMqgjPCdJkQfNAZuFoNoS2nMP9Z3qPTcldeazPJy9qiVhYpYy//DS
	5Rqw1A7xqD8Oppf6udcdyjzlGs0nB3zx/JYMcGirFFZ1jVjj6KX2e1zZppObZ0ZdZ4ZQdbxx6Ps
	5hqGK4FezEv1zjC5ytz0Y1NzYciiRllae5zMb9IkeDwUhx43d6wihJb8/JlhEamGfRwLosji6QD
	WxkuC9fKIyxpy2sWoG9bGCShtcnjAZqTbSWFBR4QVQ5GAi5SklYfdDspSRChLBkqEa3zGiGs25G
	a8JR2SeggagFN26m+ffjruLp2cOAybZEIqfx97uVtIB8KE6C5hfOByhe8CNzWnlbfu2AM7gDpTL
	6Tkbfg53+3pWH1b+yvMicqX2PfZrdvcpGM78XzTsTfL6eBviVx9J2Ccy/okS4HIMnOqBek4G70R
	vvfTmos7K9HEfcUA8/4cCbh8GlJG9qzb/1utmPao4zsjuR52qn32/hxVYqn2w4esfLnkRoDCCFL
	088yQ8UeNo3lA1z7ZX4q7adNtpXYxypCiHwsgQC4CyeJFZBWYb/lSAExOri3
X-Received: by 2002:a05:7300:7c13:b0:38d:6912:4bed with SMTP id 5a478bee46e88-38d69125314mr20905195eec.25.1798902917059;
        Sat, 02 Jan 2027 07:15:17 -0800 (PST)
Received: from vineet-kernel.. ([27.7.107.200])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm120651376eec.15.2027.01.02.07.15.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 07:15:16 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: git@vger.kernel.org
Cc: Taylor Blau <ttaylorr@openai.com>,
	Junio C Hamano <gitster@pobox.com>,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: [PATCH] repack: compact MIDX layers that have no reverse index
Date: Sat,  2 Jan 2027 15:15:03 +0000
Message-ID: <20270102151503.2783367-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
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

An incremental MIDX layer written without a bitmap has no reverse index.
"git repack --geometric=2 --write-midx=incremental" writes such layers
unless bitmaps are enabled, but when the compaction planner later wants
to fold one into a new layer, it asks midx_preferred_pack() for the
layer's preferred pack. That needs the reverse index, so the repack dies
with:

  error: could not find preferred pack for MIDX <hash>
  error: unable to generate compaction plan

Nothing changes the chain in the meantime, so every later incremental
repack fails in the same way.

A layer without a reverse index has no bitmap, so there is no preferred
pack that needs to be carried over to the new layer. Carry on without one
instead of failing. This also lets repositories that are already stuck
compact their chain again.

Writing a bitmap on top of such a layer when it is not compacted still
fails while loading its reverse index, as it did before.

Found by reading the code.

Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Proof, on master at b8df996a24 (x86_64 Linux).
    
    Reproducer: 8 commits; repack with
    "git repack -q -d --geometric=2 --write-midx=incremental"; 4 commits,
    each followed by "git repack -q -d"; 8 more commits; then the
    incremental repack twice, followed by fsck.
    
    1. Before the fix:
    
      incremental repack rc=0
      error: could not find preferred pack for MIDX b5585a6ffb1cea3854f4f05a60e7c13fc8396188
      error: unable to generate compaction plan
      incremental repack rc=255
      --- again
      error: could not find preferred pack for MIDX b5585a6ffb1cea3854f4f05a60e7c13fc8396188
      error: unable to generate compaction plan
      incremental repack rc=255
      --- fsck
      fsck rc=0
    
    2. Root cause: "test-tool read-midx" on the only layer in the stuck
    repository shows no reverse index chunk:
    
      header: 4d494458 1 20 4 1
      chunks: pack-names oid-fanout oid-lookup object-offsets
      num_objects: 24
    
    midx_preferred_pack() calls load_midx_revindex(), which finds neither
    that chunk nor a .rev file, and repack_make_midx_compaction_plan()
    treated this as fatal.
    
    3. After the fix, same reproducer:
    
      incremental repack rc=0
      incremental repack rc=0
      --- again
      incremental repack rc=0
      --- fsck
      fsck rc=0
    
    The repository left stuck by the unpatched binary also repacks with the
    patched one (rc=0), and "git multi-pack-index verify" passes on it.
    
    Both new tests in t7705 fail without the fix ("failed 2 among 19") and
    pass with it. t5319, t5326, t5327, t5334, t5335, t7700, t7703, t7704 and
    t7705 pass. The full test suite was not run.

 repack-midx.c                      |  7 ++-----
 t/t7705-repack-incremental-midx.sh | 25 +++++++++++++++++++++++++
 2 files changed, 27 insertions(+), 5 deletions(-)

diff --git a/repack-midx.c b/repack-midx.c
index 7281003473..0bedfd092e 100644
--- a/repack-midx.c
+++ b/repack-midx.c
@@ -818,11 +818,8 @@ static int repack_make_midx_compaction_plan(struct repack_write_midx_opts *opts,
 			break;
 		}
 
-		if (midx_preferred_pack(m, &preferred_pack_idx) < 0) {
-			ret = error(_("could not find preferred pack for MIDX "
-				      "%s"), midx_get_checksum_hex(m));
-			goto out;
-		}
+		if (midx_preferred_pack(m, &preferred_pack_idx) < 0)
+			preferred_pack_idx = UINT32_MAX;
 
 		for (i = 0; i < m->num_packs; i++) {
 			struct string_list_item *item;
diff --git a/t/t7705-repack-incremental-midx.sh b/t/t7705-repack-incremental-midx.sh
index 4760c920a5..48c831a51c 100755
--- a/t/t7705-repack-incremental-midx.sh
+++ b/t/t7705-repack-incremental-midx.sh
@@ -561,4 +561,29 @@ test_expect_success 'repack rejects invalid midxNewLayerThreshold' '
 	)
 '
 
+for bitmap in --no-write-bitmap-index --write-bitmap-index
+do
+	test_expect_success "compact a layer without a reverse index ($bitmap)" '
+		test_when_finished "rm -fr no-revindex" &&
+		git init no-revindex &&
+		(
+			cd no-revindex &&
+			git config maintenance.auto false &&
+
+			test_commit base &&
+			git repack -d --geometric=2 --write-midx=incremental &&
+			cp $midx_chain chain.before &&
+
+			test_commit_bulk 8 &&
+			git repack -d --geometric=2 --write-midx=incremental \
+				$bitmap &&
+
+			git multi-pack-index verify &&
+			test_line_count = 1 $midx_chain &&
+			! test_cmp chain.before $midx_chain &&
+			git fsck
+		)
+	'
+done
+
 test_done
-- 
2.43.0

