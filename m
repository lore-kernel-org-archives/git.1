Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.105.102.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797090976;
	b=HYtSs0Q3jo1XkO+bgbFEN4I8T9jBEoS5NJ2KgFwpxpFsFiGbYTrpuVE3CoAnosdhZF4K
	 dEtBfqM3OHRz918otCQXOS43hk8OBDu0Ss4ETdIO86b6mogEzY+77/DWosdPyUmLoUMk8
	 ED55v6xYhLnJ5IHJvngtxTjTifc6Lsbe1pvV72zBfTxMXmi0y/00C2F/JW9F2Nf8Dixl/
	 6nABPFl6bcg8eNp4aZ+aAbBHCIakF7ZKs+SUuCx87dvfw3MGnvTGKl+FpHrUZra0i4Gum
	 xIcNapnWBZLGY6ALBdFBcRAjGyM6Vl+D2HZFTiXuqVyxvkO2VajvYXH+6i5z5E37mnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797090976;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:User-Agent;
	bh=vwd6o/U9uBe41bFsaPxXE1lmKa/R2cmzA8K4SGgbdDc=;
	b=RN6mPsXAxWzUWjFAkdGlPn4Rjon+jXqRRaL4rJ4iokNC9tiRLuHc3x4z7Xb0HOvmUTcZ
	 rV2oHgqxBuZb4qump5261UaKt3xQ0fyB1GmroUrmlURV6/0H2DmVhJlqLEMRV70iXKVqt
	 6JCsXDSiXH+BQsljMFNDjXbKc84u7RUG0wokALQwJdjBRdeoVw825EaQh1Smx3gofcwuq
	 qOPBOer3+1PWufaUKouuMmvm/DDifEfAUrva6RxRQPcnc4I+E3Zp9D/RPxY0pqsOX4BHZ
	 Z0Y8O/203kwJTzf8mnfRpmfz1suTG5Z8i6gkKS8bTDlnQbmg4jp1Y7eP05AHfCkhv3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crustytoothpaste.net;
	spf=pass smtp.mailfrom=crustytoothpaste.net;
	dkim=pass header.d=crustytoothpaste.net header.i=@crustytoothpaste.net header.a=rsa-sha256 header.s=default header.b=rzna9Q3k;
	arc=none smtp.remote-ip=172.105.102.174
Received: from injection.crustytoothpaste.net (injection.crustytoothpaste.net [172.105.102.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3F20606A31A
	for <git@vger.kernel.org>; Sat, 12 Dec 2026 15:56:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3F20606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=crustytoothpaste.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crustytoothpaste.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key, unprotected) header.d=crustytoothpaste.net header.i=@crustytoothpaste.net header.a=rsa-sha256 header.s=default header.b=rzna9Q3k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=crustytoothpaste.net;
	s=default; t=1797090974;
	bh=pqFD1Oh1rjCyG4HA3hQ1RWaBvPhiHSMX65dyD0mP7Kc=;
	h=Date:From:To:Cc:Subject:References:Content-Type:
	 Content-Disposition:In-Reply-To:From:Reply-To:Subject:Date:To:CC:
	 Resent-Date:Resent-From:Resent-To:Resent-Cc:In-Reply-To:References:
	 Content-Type:Content-Disposition;
	b=rzna9Q3k66h9NxYZsRzNlGeiC76HeCJJbCP1GYVmtnybwtJp9ptLveqYsPsEbszgU
	 KIhoVVgJSQEFRVrb4vozg3XUaR4Xey2z/lJ8+BDFoyLZSjnslOb3qxedVpRjmMLM6Z
	 MsU8NC8+hoYs7+iEGVo7ZzG84ukavPwJKSJgC2c5LdfdPhWFJQoWNTLdzwBjaql2LN
	 GZhR/xQU/PDa8Ke+OaNLUVdx57LcdIoU+jxkMOQaVnuci03zELTl8Bzn0BPY9wkAa+
	 2klsQ0AwBe0ch/tgV/WXLiApZ9bHNT22XuBkb5Zd5aP74h5OgH5hPm19oy3GqepPdI
	 CqEPcm8pZw+oHIjetVcE30av810QIJ7JYnwEqVnlnNiRlyM6YDtZMVqrsEtHyYwteX
	 25WZ0PkxymY3HCAFgbDw6QCb4IIxMy/UnvFFBfQu/OzUVOLeaDM++syHuEGo7Pvgp/
	 7AIN4mjDkUPGMi/Bl52gDVBUTcvhMv/D5+R116FQW5cUK44IHJc
Received: from fruit.crustytoothpaste.net (unknown [IPv6:2607:f2c0:f00f:f901:d5c3:5461:1d09:4d18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp384r1 server-signature ECDSA (secp384r1) server-digest SHA384)
	(No client certificate requested)
	by injection.crustytoothpaste.net (Postfix) with ESMTPSA id 5920D407C2;
	Sat, 12 Dec 2026 15:56:14 +0000 (UTC)
Date: Sat, 12 Dec 2026 15:56:13 +0000
From: "brian m. carlson" <sandals@crustytoothpaste.net>
To: Jonatan Holmgren <jonatan@jontes.page>
Cc: "git@vger.kernel.org" <git@vger.kernel.org>
Subject: Re: [RFC] Downloading files/directories from remotes
Message-ID: <ax1unQMtN__on8oc@fruit.crustytoothpaste.net>
Mail-Followup-To: "brian m. carlson" <sandals@crustytoothpaste.net>,
	Jonatan Holmgren <jonatan@jontes.page>,
	"git@vger.kernel.org" <git@vger.kernel.org>
References: <f9a23991-c3e9-4310-8ae2-4457beca6c23@jontes.page>
 <axx8Jniez7SqDXHT@fruit.crustytoothpaste.net>
 <c9aaabba-6f49-4573-a187-fab7b2142666@jontes.page>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="TJB7HtHoorYOhdxN"
Content-Disposition: inline
In-Reply-To: <c9aaabba-6f49-4573-a187-fab7b2142666@jontes.page>
User-Agent: Mutt/2.4.1 (2026-07-04)

--TJB7HtHoorYOhdxN
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On 2026-12-12 at 10:29:38, Jonatan Holmgren wrote:
> Hi,
>=20
> On 2026-12-11 23:41, brian m. carlson wrote:
> > I definitely agree that this is not widely supported.  But I don't
> > believe a new approach would be any more widely supported.  Forges which
> > don't support git-upload-archive are not likely to add this new feature.
>=20
> Perhaps I wasn't sufficiently clear, but I'm not proposing a protocol
> extension. My intention is to use existing shallow fetch and partial clone
> capabilities, which are already supported by GitHub, GitLab, Forgejo and =
the
> likes.

I think it's an interesting idea, but I would probably not use it, since
it doesn't meet a personal need I have.  In that context, I could take
or leave such a feature.  Perhaps there are others who would want to
see this functionality, though, and maybe they'll chime in with
thoughts.
--=20
brian m. carlson (they/them)
Toronto, Ontario, CA
Speaking for myself only

--TJB7HtHoorYOhdxN
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

wr0EABYKAG8Fgmsdbp0JEHwMSWKIh6KBRxQAAAAAAB4AIHNhbHRAbm90YXRpb25z
LnNlcXVvaWEtcGdwLm9yZ2dELlJ2ot3iF0zZ3cGd/kagltrWFdCHdDm7jvFGkjtM
FiEECCzmip28ZfuD0cORfAxJYoiHooEAADvaAQD+SF2UheRP1NNB5K6aamjL6Cpu
kHiYwho0WjWLDhCfUAEAng3S3lc6UR9jGnfEELZXQULY27m7X1snLEzfIE/EnAo=
=IXfq
-----END PGP SIGNATURE-----

--TJB7HtHoorYOhdxN--
