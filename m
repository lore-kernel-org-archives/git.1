Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798300731;
	b=zNoKBuOlj3WtRHJXPcYAvR52lFqOAOFotDSYeMc2QNjZA1WkF/eXgJ80B0uO23APEReg
	 N73Ma3XK/ixDD464fs8RNLc3/VZSA9ZAPdo1ciMSXX1X2nFgCSApnMbuGzj0rU7RlftFC
	 YfM9vzb/2jBWj0G7UuSdPnv/Kq52WQglTwkJ+9xR9kpAJTQqcGEqFslCVr8PJYe4hj8p7
	 u3Umi/meSjMtbaGl+S6DteVtFrkGdI99XdToMPYoRBDEOMS8g1l4JtbdLfWm1pNYVXHS1
	 hqRJSczRpPf0YAHJNEkEefTM/UEReRoyRA2+P7eb8L+RaPWdt/KQVIB3oPI8qqrMW3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798300731;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vOh+587PfOV6ePsPVQqsr3YW4Ii/tC275NaDzcDOecQ=;
	b=KUQbwp5JUEJewPwYZDcfc07y+GY1RFsblxYYhR+Ij004Hd0lGxHYgNad/UlT26ikXvrw
	 fB0PDG840iDOYVCtO3Ln3iYfxPYBnZyF7DPNWT0kDRn/A8FZUY6wZJ1pXTZ2YIB+TMET1
	 e4Pd8oXaJj4wr+yXzRINInIbrYThWfcqzqZGXAWuw4W1tGzaVRmW8X2Z8zhfvkr3SkBVY
	 beGc5hUu1UlSksCjdhnpnVk8+aWdCRbxk9TgkPWUDSeSpanjTJvaVI6Hs0x32t/k9Kihn
	 mb18UW0ERninEZ/5oO+29RBiIaZOikOrWfwdj9e+r295ki3bT0aOJQe/q/1hIY1F38w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fadggo4K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 997FB606A31A
	for <git@vger.kernel.org>; Sat, 26 Dec 2026 15:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 997FB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fadggo4K
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce1b8d16c31so1889161a12.1
        for <git@vger.kernel.org>; Sat, 26 Dec 2026 07:58:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798300730; cv=none;
        d=google.com; s=arc-20260327;
        b=e28Njmm0ElWtTECdwdA7KrhugnYbybF5Bjl/DGVVWr5CzU6ArHW8URvE7J7bK1BGvv
         NbxX92xGDImN+3kpUx3yuIBJwRR39omkN4ent7YA19SmKm6LxWmmBLOStxn6h+qVRGJ1
         6LLCsExUXOwT3S/nhO6EMRt4EwmbaX2uYBq/sUlo8pZiwkv7zDowZ/rl8jblvAgiOLAW
         6UM1kKyO4g03e4f/9xn2HSvVqdLlVeBf6RUKCcvMMp/BIDhRBnT96IFcBZFOxZ4kVaO3
         TnOkPKiAx2hO22KBxCqxJ6otoCnzhLZDoj1Hez5oIQufqKsuh3Rgh7xWXTfm8mLM07lM
         7PkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vOh+587PfOV6ePsPVQqsr3YW4Ii/tC275NaDzcDOecQ=;
        fh=TdxOgbtDnDGaO4mOQBOlIXLS8vxmdVUSByMqIRDMjKM=;
        b=LK+AbzwBJhGGAlXZJWYQ0JW1bhH3Cr1o2iYDNRSezZlDmhE8AEN8gU8C7UAPUxwycq
         lOFXKs5ANtcEM7oaYh5Q0Pa68s1laNVk/cIfBdie/K84m+Ddy9osqTUitxnk8J/5Duzi
         FgQVSJm859kE9u+jLK9KGHyXfo11hdTiswHDN7FiVN2Ug+ul9wDn1pr45sECRRtXg9b+
         i12R5NNiZNv+b3iKza5f4Zp2qXfbmCsvdWgk9NXJNp8mj1RnNZbgfcsD3EOS2u1f7a+u
         rat27PDDVCLnkrmkOP//PYOem3vqZZR/0+4R4ywjlQV4n0CzTX2IH9TDASKij0/Bx004
         5clw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798300730; x=1798905530; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vOh+587PfOV6ePsPVQqsr3YW4Ii/tC275NaDzcDOecQ=;
        b=Fadggo4KB+eqs7X87KLvmbmPp3T0zwh2SSojZNzR9j08//z1wznMXYoRahpcu9cyGr
         F6eO7adam+A/oqQYS64zCsJFKHJ9UM63i/aP2PD+l5VFs+Z9UYPIjtPZpGjINny4T2zf
         zY3NtxJNtpdvDbAJ5/QC8wmor+MbSX/nmULyN71/zuCobvKQhAnugsZ9zkFi6nleJ1PP
         RWBXY/oxy/KrjpURGNHhye+awshS5OQncZXYpFaOxfAokt6ZpuMHXVfMd4vl8P4iPbFB
         GLdZN5zmkSV6WoD3UVZto8oxktwKJ9OUkKU1FjX+Tcxd7AOXkXC0yctLdc6Fs01tceve
         baKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798300730; x=1798905530;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vOh+587PfOV6ePsPVQqsr3YW4Ii/tC275NaDzcDOecQ=;
        b=RyaVo8VuJxZ1eOnSSabBdcxKVhZd2dwGCKlQZURwBiANs7Wn5o7mbgPX/fR9mCxa5X
         CqKBgT1vfN+ywVPCc/VCCDsYvBeRDSGL47/F043jm93XqD0oj8UAYQhAismpRAB9VkoS
         /e5Mv9RD5wLTP72o7k7v5CyBGTpbqrRhYaXdsbLuZSfr0EoTQ37NxCq7VHODyjoP0GcF
         sf53TjW34315rEIOdquqgawkMo0vdJKV4fbKnNjGb6j0bn3vUpRFCeoXDosuYm54MASz
         +fR0SeOZelSlP6hgG1vMMNBtQxr8BHVNyQwVvQX6KOLuu1fs4bFvTMJZFtAhJ5x6qpPn
         0JcA==
X-Forwarded-Encrypted: i=1; AL+hErGU46RBaK/wRYJPeOtCMnrcVan6sFO60SrnR+1LUYr3G/7/tNYNqyryuHIsh81OLCVGMn8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLXxxqFPajit5wAlCm6u93Rfb1bjiZkR0kv6E1stRGqb9zj+Uo
	1kTBYv5UnObTEXA2nBSPHacxqhNp8ouZdxCqyqJwIyZwS61UWpZEo326FHOwlq29t3KgNRsSQxZ
	r3YeljU+AO3tt1ejI2e53b9r2gfjmk3eVDh/RN/w=
X-Gm-Gg: AZFdTZfmpSflHFxNPVK+yYaBdvvdWkjAFtzZzrC9fbjvZER2IUHUYa/7HVI8BZM7UmD
	0Spvio/84EPqj4ASIvNO2E2Acp3BqmXyh0k2fP48qQYseN8ZAmAVUpW93NJh934F7xycZxCy45o
	0HXklhNqPG6DWI968337Ptg4nD8zvPr6CQb7CGCH4uWLVtam2QdGrFxsu0d1yoy1YHqVCsMSNqL
	n2GFoOK0DHX//G18DJ2t8AKmMpO36iAX4c1o+KOqGvXR9kkA+BM0ZTPrwA9Tk7wFAC71fG7byBR
	Nha5oHw5Vtf0piZwAITYK8osXrOLvJELhxGxY5k/qPnHWjFeAya0Rb4XlOA2FWP3pdahv1HThNR
	yc+5Mb0qtss9ve2F3N3sx5d5EgaHeuFCxvYQedNj3qOwZRgEetEc+MqQnz7iXlWt6H7P3bPOBjm
	TnrJIExjPAORp80Y/6mAdKmDFfnEYbVIYRuyZnJMlQLPm/60LjTrBnOQDzR2tv+QDFYA91wbp8a
	4aqKNwcC5OqlZow9k0DgZKzpxLRp7UTSk6gkQ==
X-Received: by 2002:a05:6a21:8210:b0:42d:2b03:e7cc with SMTP id
 adf61e73a8af0-430df9cc4b4mr12702282637.57.1798300729826; Sat, 26 Dec 2026
 07:58:49 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2397.git.1798255681328.gitgitgadget@gmail.com>
 <E4BA6859-4617-4446-8FBA-06F8286FB0F2@gmail.com> <CACTEQEmrW35=fUAunMymh8mjvr711Y3y8KRXvO93sPOC3E5GLQ@mail.gmail.com>
In-Reply-To: <CACTEQEmrW35=fUAunMymh8mjvr711Y3y8KRXvO93sPOC3E5GLQ@mail.gmail.com>
From: "D. Ben Knoble" <ben.knoble@gmail.com>
Date: Sat, 26 Dec 2026 10:58:38 -0500
X-Gm-Features: Aa3M54o42lnxJJ0Rdr5UYtEQb_okXnLg05MRSSrCBjZR2-DhkHDpTIhgtJ7ScFQ
Message-ID: <CALnO6CATTOVqDqgspExSC7HttSGYKXgw3-ZTKpkfcQAqp6Ef+A@mail.gmail.com>
Subject: Re: [PATCH] rm: avoid rereading trees for every path
To: Sumit Kumar <sumitkanpur2005@gmail.com>
Cc: Sumit Kumar via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 26, 2026 at 5:29=E2=80=AFAM Sumit Kumar <sumitkanpur2005@gmail.=
com> wrote:
>
> Hi Ben,
>
> Thanks for the review!

You're welcome; one advantage of being awake with a newborn is the
ability to thumb out an email late at night ':D

> > It's not obvious to me : are you saying that at each file to remove, we
> > check for local modifications by checking the entire tree ? That would =
be slow !
>
> Not the entire tree, but close. For every file we start again from the
> root tree and read each tree on the way down to it. So if you remove
> 1,000 files from one directory, that directory's tree is read 1,000
> times. I'll word this better in v2.

An example might help. So if we have a set of files a/{b,c}/{1..100} and do

    git rm a/b/1

we read the root tree, the tree for a, and the tree for b? And further
if we did instead

    git rm a/b/*

we repeat those reads for each of the 100 files?

> > Does the proposed code check for changes long before the removal or
> > immediately before ? I suppose either way leaves a possible TOCTOU bug,
> > including the original code, but a narrow window is better
> > than wider :)
>
> Same as the original code: it checks all the files first and then
> removes them. So the window was already there and this doesn't make it
> wider. If anything it gets a little narrower, since the checks are
> faster now :)

Hm. If we do the tree read on the way down to each file removal today,
I'd expect the sequence like

- read tree root/a/b
- delete root/a/b/1
- read tree root/a/b
- delete root/a/b/2
=E2=80=A6

to have a very small window between each read and delete already, but doing

- read tree root/a/b
- delete root/a/b/1, root/a/b/2, =E2=80=A6, root/a/b/100

to make the window between the read and the *last* file a bit wider.
But I may not have understood the original sequence?

Further, if we consider "git rm a/*/*" instead, is the proposed sequence

- read tree root/a/b
- read tree root/a/c
- delete =E2=80=A6

? In that case, wouldn't the gap between reading the "c" tree and the
last "c" file be even longer?

OTOH, I agree that any such windows have to be shorter given the
performance comparison you showed, so=E2=80=A6 my brain is a little fuzzy ;=
)

> > I'm not sure I understand why the diff command would report
> > a change : this is the first time in the log message a merge is
> > mentioned ! If referencing the original report, providing enough detail
> > to be self-contained is appreciated.
>
> Good point, that part is confusing. "diff-index --cached" shows every
> conflicted path as changed, but "git rm" mostly skips those before this
> check, so it only matters for conflicted submodules.

This is still confusing because, in our conversation so far, we
haven't introduced the merge whose conflicts you describe.

[goes and reads report]

There's no mention of merges in the entire (short) thread. Is this
some kind of plausible-sounding-but-irrelevant truth? Or did you have
some (unspelled out) problem you were solving by not going that route?

Putting my "guess what you mean" hat on, I suppose you're talking
about the behavior of "git rm conflicted" during a merge: when I make
a conflict in a file on both sides of a merge, "git rm conflicted"
succeeds and marks the file merged. Meanwhile "git diff-index --cached
-r HEAD -- conflicted" reports something like

    :100644 000000 <ours blob ID> <null blob ID> U conflicted

[ironically, this is not how the manual describes unmerged output,
which says both sides should be null?]

So perhaps the concern is that "git rm conflicted" must work in this
case, but the diff-index check would say we can't throw away the
changes? In which case we'd have to be smarter about interpreting its
results, or consider the alternative you proposed.

But the original message said it "reports an unmerged path as changed
even when our side matches HEAD", which confuses me. Wouldn't our side
and HEAD always be the same if starting from a clean "git status"
before merging? Or did you mean something different?

Maybe others are not confused, but I personally would benefit from a
spelled out example :)

--=20
D. Ben Knoble
