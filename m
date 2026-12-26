Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798315911;
	b=u+6oiwTYfxfA4vVitnGZ8e44juRteV9pEwFaQWPq2eFMDsuwLloE15Jicf5WpkkxRGXJ
	 W8Rxnfy0gj3V/UfPG74sEPWG5eqYjH5y+MgMIWq4HyUDM6eGl6sW5eXq6ZUehCSIdf/hC
	 y2lvWVXSxuF6Rt1GuQK5IY1+9M6ebZCM9C3zD54gfqZtgJQjDBrT6IQpU2hJFPVpouMMh
	 PnrLX2V8tvds+txZV4rj46OcHwMV4ycE4RL9yzMJYoeggNTWv5+3LDmddPNzo5H4YsRDL
	 gieG1c1Xa1p7paiZHG0z85NON0sDKLinaX1pYNm1bhTqaRAjAdApmvtT825VZ6HR6vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798315911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=DrzgmWPvdAn7UOz+DZGlgfuGr/uMEwNPlhCCsAfH6Q8=;
	b=kzXtl2LAvBGEchcco9n1Kn+QfSvjWDykIGsAsFufG2JxTKAXiQbdq/6Kl3Vn4sehNhB0
	 +y4nLdkgE/Kpw/llSehRIAMOpK2zh7uG8OOMEsfSvQBUQBIGCGq9ga19zTuvTIoMSFf0e
	 yuGUAq+SXbf3qqkku4GU/ezy/+UMBgKOvsGy7VVmy0EoGPoP/rnDuVpY/8Dn+JnSnKXJi
	 4X0jxfHUtZ8chCguPQaR7fcgp8kJ5IhvBybFEEN8/+tyWzldhsWTC9+4g4WbSalQ2CBz0
	 WyeNj6cG/V9ytBgkw1OiiJTZnsroF2m8XVig1A7RZZH9DvfVSTVid9wkWAVPFtrUP/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K3VxggUh;
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54C29606A31A
	for <git@vger.kernel.org>; Sat, 26 Dec 2026 20:11:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54C29606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K3VxggUh
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b8f7e93005so35263097b3.1
        for <git@vger.kernel.org>; Sat, 26 Dec 2026 12:11:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798315910; x=1798920710; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DrzgmWPvdAn7UOz+DZGlgfuGr/uMEwNPlhCCsAfH6Q8=;
        b=K3VxggUhnRNwdJ+T9FLMyKlHv1GAGUf8HCrfuDXY87hXCGf5bL3LjeaBZdTvAMAgKt
         KU2curDXOf0VEnqzbL4Hy4wdS/1O3Cym+X7LCohHHq2TMu2gTJvPXzToyhRSVEIr9ZfT
         t6dwv7jIycr6ogbrTYSL+oj6bto4VQZx/HeZpyqWfu2ot1l7Ap0YMepGfOxZDgE+Lg5V
         Fha57DD4jSrMlNSnm0wypf8JNS50hd8g9DbFkT6Q3fENnGwxVtN0uitBj2naqBkEpFSe
         8hzudcZyZIMIBpX53hsxxqWuclKTKOftzQjD7PLIQ1GoeozmISn5RM4MGN5ldvk/IRyv
         CUBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798315910; x=1798920710;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DrzgmWPvdAn7UOz+DZGlgfuGr/uMEwNPlhCCsAfH6Q8=;
        b=r8JfSFfZoHEs/NJRIiAgbRJnTkQL8H+sfL/BWsFU1Jjk8gBwAua26wK/+ihpkeY+EY
         7hGqFN4FNqAn5f+sH/KTJJ7BmWaoNFEFXyiCpUOlVx6tQQEXiI1xsbcI2RVgTLakYm14
         TT+bnvQh+MfrFRFQ85zzF0LTWXIc//IkI8RI4g3HtancklWGkiXog1yqjdUp/Vwtlf0E
         DMnv4DOWQGsQFi5Z6+GEgzZ3oeEdpgGA9NUXPq7URQ6/pjSwTcxdqTottR2xljQ87EBM
         X/sSmuxUz5heiON3M9mGl1nRBu3ZP686UrAchwFJNRSl+6J8XSbBKfJrlGhAEgG5YyTK
         72IQ==
X-Gm-Message-State: AB4q+uF6iV2ilPNduIfvOMqBH/VJmtm06A0u74k3zB9VyZAmA5bOc7iP
	jy6g/q3ZZ5bNiSPO10A2NHyU9xfUvtvbmFYvlO3uChm64ykaSGnVh7NVz1NvF9hm
X-Gm-Gg: AZFdTZcmXPBeEeThQ2Sv+R7XKwtH+BxrTrHlPsCaIU244bY7mLPMPvbIvvlquBUTxRh
	EyNr/eqxdfKli49dNjid28Npk04zM9otgdBQTYxRJXMV8pqyUk8qKl3z7ZAT+tV0yL/3DIMXHSp
	hhYJE5PNQm0OQca3Tfh0zA7ymtiEZ1wnJxI4yEWNC24plBvSCOywORpeaeTxz79zj09geF5SoVH
	zlhsynCJcYc9r0njKwds3v7Y0v3eqNc63Z5ngGMdTby32IxpGYHcJrh5465vd2MH2rRSWWHBozE
	KlZkqLHJSOrxTsqk7kq6Jjl9uGbwl3sFcHvyy/sLqvi5LlUq8tbqUc+5hWAwnwZ4aBqZKPDiYhN
	PuccOwn+Od+lMe7ZX4mKexjNErHYqDjWPla32Tl/YVJXQzAZatfYXMCxKK0LkGuQx0zklz7t3Cm
	RuGXBxVOvvRHli/kpEd48CNNzxNA3dqWxdcy0m6boXRBsr90W5vbtNv+Y9Gx7V5rB2GMJsdJPEq
	z3VjaxijXeuNhfqUAN/ATliq/XrkQQJWGodkxSoDfj4o+cSebQ/PB5h3fPprb+ScBq1VqXzvHg8
	yP5H6mLSPM37Fr+IBL8INYhtyeKo2jpv4jIpUywLJRotsnj5BiDhSVMLRXZs+9VRzEk1x1xyQdS
	lfTPPkaZ7qSOlHlOkYM75IQDVjvkZy8LVuXFDVFsCwTHbPXpSESKmpwkWMnj689Svt8k5/l6u
X-Received: by 2002:a05:690c:e64c:10b0:8b7:bb35:4c62 with SMTP id 00721157ae682-8b91913cc95mr23030857b3.9.1798315910294;
        Sat, 26 Dec 2026 12:11:50 -0800 (PST)
Received: from merguez.lyrebird-fence.ts.net ([2605:a601:9d46:600::9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8eea7dddbsm96074697b3.22.2026.12.26.12.11.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:11:49 -0800 (PST)
From: "D. Ben Knoble" <ben.knoble@gmail.com>
To: git@vger.kernel.org
Cc: "D. Ben Knoble" <ben.knoble@gmail.com>
Subject: [PATCH 0/3] Rename prefetch refs when renaming a remote
Date: Sat, 26 Dec 2026 15:11:23 -0500
Message-ID: <cover.1798315775.git.ben.knoble@gmail.com>
X-Mailer: git-send-email 2.98.0.316.g4bc28cfb24.dirty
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

Topic name: dk/remote-rename-prefetch-refs

Topic summary: git-remote(1) was taught to also rename prefetch refs
when renaming a remote.

Hi all, this short series helps Git not leave behind old prefetch refs
when a remote is renamed. As patch 3/3 explains, when renaming a remote
in a repository with maintenance enabled, the old prefetch refs stick
around. The next maintenance run fetches new prefetch refs, leaving the
user to clean up the old refs (if they notice).

I don't see a use for the old prefetch refs, personally, if a remote has
been renamed, and they take up space which can be reclaimed by removing
them. By renaming them to fit the new hierarchy, we effectively remove
the old ones.

Patches 1/3 and 2/3 do some preliminary refactoring to avoid some
duplicate code and allow the rename strbuf manipulation to correctly
respond to new contexts; they should create no behavior change.

Thanks!

[1/3] remote: extract rename_refs helper
[2/3] remote: rename refs relative to a dynamic prefix
[3/3] remote: rename prefetch refs with corresponding remote

 builtin/remote.c       | 29 ++++++++++++++++++++++++-----
 t/t7900-maintenance.sh |  5 +++++
 2 files changed, 29 insertions(+), 5 deletions(-)


base-commit: 4bc28cfb24f1399d60b7b9ca8c15fca5075cbee6
-- 
2.98.0.316.g4bc28cfb24.dirty

