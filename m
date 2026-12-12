Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.136.2.40
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797071398;
	b=0sosOReOJyNEM9q8yVR+mxmH/ocyvCkqxGUoiXYM21CL9gHp3141cbiuKz9cyQ4o1VWa
	 ST/mziZGQDjPjYEAmSeImj6uBIFL4VNbO50FPgm1+hON5bewceA2gHL07Zl9yBLYzwTzH
	 6X2hEG6zZ6E4LZ6k+/ph5nyON2/Rr4e21zEVN9PI5owOOMUAXBDE6yyMYMdInB4gI/b7D
	 eq9N69xO2WucH7KvfXRhRPsZlm+UGa4J5U2wiqCzE3JEZ8xzoIKlHSXxQvQTCghVMEymn
	 fnF0r8CrRPjnfzJvKLc+7MbZFxzLDSUkSqZw4RjwEoE2tkx+YpZREWsHRXACxOFax1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797071398;
	h=DMARC-Filter:Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:
	 X-Spam-Level:X-Spam-Status:Received:Received:Received:DKIM-Signature:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:References:
	 Content-Language:From:Cc:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version;
	bh=4mT0BZ7TronkTOVjQ0OJYT+njiZi3tt4KEM43NRw+Ac=;
	b=4Td0ThIZ2O7XFfcf+48mY/7cKnxM45/HNKpwOrGpP03yHxc5hvuI1003ENcuIfxbea5y
	 9Tt3Avj2u3DcZc9wcWe/SdNjRMDWwnetDd3GiWSxIbII7lLayl4bJFZGeg5GL5hukfKM8
	 gSthnDZdVEfyn1Rf/mdp4K1YL8pMalgs3Zn32zff/wAl3ZX3w+VeXQa6ZsQyo6iC5QoRG
	 rxXmZdV4bM7UYS//GudzXKce8kbH7WnFSx/7vjxm2kAD7RW1lO0i9GMLohwPcnz4oc0yr
	 SOyLSlFhi9iJzL6O40RmBh2SoJ+fzTRfsrz6HHX1Uvp9HHBL3xFuDL4iGrBA9VJtdOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jontes.page;
	spf=pass smtp.mailfrom=jontes.page;
	dkim=pass header.d=jontes.page header.i=@jontes.page header.a=rsa-sha256 header.s=dkim header.b=ezzn0bLo;
	arc=none smtp.remote-ip=79.136.2.40
Received: from pio-pvt-msa1.bahnhof.se (pio-pvt-msa1.bahnhof.se [79.136.2.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84A0E606A31D
	for <git@vger.kernel.org>; Sat, 12 Dec 2026 10:29:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84A0E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=jontes.page
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jontes.page
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jontes.page header.i=@jontes.page header.a=rsa-sha256 header.s=dkim header.b=ezzn0bLo
Received: from localhost (localhost [127.0.0.1])
	by pio-pvt-msa1.bahnhof.se (Postfix) with ESMTP id C0C6C3F4E5;
	Sat, 12 Dec 2026 11:29:49 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at bahnhof.se
X-Spam-Flag: NO
X-Spam-Score: -2.099
X-Spam-Level:
Authentication-Results: pio-pvt-msa1.bahnhof.se (amavisd-new);
	dkim=pass (2048-bit key) header.d=jontes.page
Received: from pio-pvt-msa1.bahnhof.se ([127.0.0.1])
	by localhost (pio-pvt-msa1.bahnhof.se [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id qlfQaUknmrPZ; Sat, 12 Dec 2026 11:29:48 +0100 (CET)
Received: 
	by pio-pvt-msa1.bahnhof.se (Postfix) with ESMTPA id 7ED393F39E;
	Sat, 12 Dec 2026 11:29:48 +0100 (CET)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D57B243804;
	Sat, 12 Dec 2026 11:29:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jontes.page; s=dkim;
	t=1797071387; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references:autocrypt;
	bh=4mT0BZ7TronkTOVjQ0OJYT+njiZi3tt4KEM43NRw+Ac=;
	b=ezzn0bLoPr7NirN0Z5tGp50nTqS9G3ISA5UwN2XyWf6zd9K52GJ8G9PDnYzq5zUOFKsl9x
	b0bOMctnkjmYq9ufiYtA/Td0kKJqIM5nw0XPZ92W005rv780hZcXokjcIeBnx3hYPFkR23
	H0bk1tWPYs0ETGKbycFt+BiA7VaiqNocTCZBn8E2iM1QO4epQVy7U3fiIK9mdsKWSMo8dj
	X8vW7/g0tjPZu8LiG9NW6pfWeoDClR0F9M48hihbZR7UTMPj9Vvz1XtWivE+bv5P6BtnM8
	79FP5XHxHrDgFqnUuALcPRcV9DFHqoe7RPufyyGce6Uwd21kateRPZs4eHryIg==
Message-ID: <c9aaabba-6f49-4573-a187-fab7b2142666@jontes.page>
Date: Sat, 12 Dec 2026 11:29:38 +0100
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC] Downloading files/directories from remotes
To: "brian m. carlson" <sandals@crustytoothpaste.net>
References: <f9a23991-c3e9-4310-8ae2-4457beca6c23@jontes.page>
 <axx8Jniez7SqDXHT@fruit.crustytoothpaste.net>
Content-Language: en-US, sv-SE
From: Jonatan Holmgren <jonatan@jontes.page>
Cc: "git@vger.kernel.org" <git@vger.kernel.org>
Autocrypt: addr=jonatan@jontes.page; keydata=
 xsBNBGk7AzEBCADfKU896PNW7nxXtZaJp2oOVXbPHutBrfiGG8XAxqtSs3HQIZN96SVFSVLP
 XLX2iYUtL0VynTAhxnvnbbaPSIMfyNDkXJV7PTv7SAWzKBqe8FK8i24MjEPt5KZ5k8RZypvN
 3gITqGC9w2VE7UvaPsGySRz7m3VvyC6nM8ebertEJL7hGsUqYChmgDh5ub1FmaapEgv8SCBF
 HUyI+ngeeuG0x6cSTJKGtILPyERETY+4u+6R9f7OysqVturUvwQGjaYSmKpC1/Dmhsy6K3IF
 upgeRhL5l5xYVomx/P2WctMQTE0JmyLaLoAhn97g53XXMSU4kncKdH5aw3kVhC9e2v5tABEB
 AAHNK0pvbmF0YW4gTG92ZSBIb2xtZ3JlbiA8am9uYXRhbkBqb250ZXMucGFnZT7CwHYEEwEI
 ACAECwkIBwIVCAIWAQIZAAWCawBd5AKeAQKbAwWJBA7CowAKCRALlDHy9wLKv3/gB/91iu38
 XTrbSL5TsKRnXrFRzyPnkoYqdABIqnhz0lLxyVL2xI8Njx+DGmK4Dymd+CvL5pvMCDHZMJoT
 jgh5EuEtgzbkw1AHJLFff6tnxxF3+KH6vISrLQAgQWUWHTUBoXcaKdLbdP64sGOlssRGJT0Z
 TR8SEu+F1i/glSh5/bHZtrumuIP/bfUmGbwAY5dWY6jRWUCJ2HgylBQBX3J6xXirDndKDz5S
 o/mvVErSmhhMLPMm32d2j0N+5Z7M7FEmRA8jBXwtk4vCKE7GM7nb9v/qd98vYYLMtJqDB08q
 h5orZJBNgb5JE8NQ/NlFRuu3z/vPpo/4vPtifNJTAZ0xnq1azsBNBGk7AzEBCADB+rt3zbY/
 vPL5IxeztguTR6FsaHA2PL1Q62T85YJEwbP6VC9d5mJqWKbOjSG9Ne3+a0qlxOWzMnjFBko/
 qS3VjCCgQmO0AVMpsQO9OQSDYprJv9Ul2EMoDsUv2o4Mr/RzPPspXrTi08t55yoqXu8AWOm0
 SWSf58+4klWBDFZTrMolVnoG5Cx4cwV6bSvPQbkTDb51w5Gjf4inNT/WYOfUrsJXehm5olOt
 w2XrH96YMvx5Jdw61wHMU+IErnlZG9Z0u4KBDwMcJX/hPl0S3yi0tztnM6PcbwQ/BJMwPdcp
 3J8yqx6c7NvGhR1vFlyYYhwkvZKqf3uumgcdBn/fXDmfABEBAAHCwGUEGAEIAA8FgmsAXeQC
 mwwFiQPCS7EACgkQC5Qx8vcCyr9AjQgAlOoaG0LLMPGT6WaDPkIc+U44KhlLpd89/l0o/OWH
 rBvdRc0n1o/8rlEGtLsWuTms9Q8J6duDVWtc/DnE5bFkuxCh7KRX0DPBVR3EZezrz4+cciC6
 qjotTwXR5/55MRAuGJIfRQEu+2eZX5YWD67SALfK2Fr5blCu+9tEejDv+aXaxV73vUa3rhC4
 neFg1W4pOgjbOUtSt396EMjfP/9zrfsYcC07ar15SpKdX/njB1Za+CJf2Cn/auFO7Pa0c7u/
 TzWI++BtPKZb7nZBlayMea/NvObqtL5/ZhTm4Lg4H9qdZvF58BZTPADzXQt+uO2/SQQiquv1
 m7I/up+D2xc2bQ==
In-Reply-To: <axx8Jniez7SqDXHT@fruit.crustytoothpaste.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi,

On 2026-12-11 23:41, brian m. carlson wrote:
> I definitely agree that this is not widely supported.  But I don't
> believe a new approach would be any more widely supported.  Forges which
> don't support git-upload-archive are not likely to add this new feature.

Perhaps I wasn't sufficiently clear, but I'm not proposing a protocol 
extension. My intention is to use existing shallow fetch and partial 
clone capabilities, which are already supported by GitHub, GitLab, 
Forgejo and the likes.

> I'll tell you why it is not supported, though: caching.  Using the
> forge-specific interfaces over HTTPS allows caching of repeatedly
> requested files and archives, requests for which tend to be extremely
> voluminous.  HTTPS also allows things like conditional requests and 304
> Not Modified responses.  304 responses are a substantial portion of all
> responses and sending them saves both sides a bunch of bandwidth.

I understand the caching argument, though. The motivation is not 
necessarily to replace forge-specific interfaces, but to provide a 
convenient, forge-independent alternative. It's less bandwidth for 
forges compared to the usual 
clone-everything-depth-1-and-copy-what-you-need-then-rm approach.

Jonatan Holmgren
