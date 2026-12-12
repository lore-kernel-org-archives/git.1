Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797049162;
	b=PhGPbIooQqPcruqIlXw3/MJQ1FV2a4VcLwqP9ZoaahkhZFZWy6ObFeB3Inzvmp94sVJ2
	 CaNCxnK67WXBaT/XaxvyZ2ZuSLXdEBltvSA6yEDcmKTih1UV+hnrUwRKR4voNYddaQH/m
	 dtO3Wx0Lcs9TLsKytWY2uasPO9x2tMmrEc1920kdmIXt2erIGU7EN/bJLoJgyzX3ax4KN
	 uuOV8c3Atdj2x0ci6QWV2cbVqc2V84clBd+5RRpDD42mgE9feskNEQ79NsYtnroEWanlZ
	 d/5MnkwFQCYlGmCMstEgw7iD2icQVFuhFVaPPhEQzi4IdKZERe/aWA0D+oI7NjhZ9vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797049162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=i2jbamX90vpJK9i9316IWS+TQL1LV6SUvuQyl3c2g74=;
	b=N9R1Pkka1KKVigXkkeHEAXc5h1JEXqcJiXJ8T6Z8/2omdZw0mBDIdzf6HY/ueoNn0PQL
	 +EP3PHcv774mAkWaqzlqS9s7ta89nyO+dxda2syauY5bsyiTFrfRzgNzlzJavKOo73G9J
	 8iFpV3miU9AokENZWmBmVfMWFRZtGAJj+b0ezZ05JH4X3qsTUzqc+8WIrKkBHosEGSBtU
	 xfEqSw6KVZ7XEWEZW57UIt0Zq5VuCsESQ1yuZktsb9wtcSBp7TKLPkGXNveTAAAOQte/J
	 9aVMyr5LAcpeLdJ3CqKOGFjXGxrQQtwWKpb+kODBPsTRtAv9YrBRKhygiJfOg0Nwgsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cbIFVIHq;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93AA1606A31D
	for <git@vger.kernel.org>; Sat, 12 Dec 2026 04:19:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93AA1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cbIFVIHq
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-716b58a4365so1027605eaf.3
        for <git@vger.kernel.org>; Fri, 11 Dec 2026 20:19:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797049160; x=1797653960; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=i2jbamX90vpJK9i9316IWS+TQL1LV6SUvuQyl3c2g74=;
        b=cbIFVIHq2igFcwbemB2BvsUbSWgKQpFp8Di7Mg5Xzq0+/GxHCQamJPPVg3VI0SqFWm
         /BF5jiRC4Zx1aljeZmhTv1kHQSH5vdEkXU5C9vdiHnmD6/+vIHsfTvcMtLdjsIVZdWBw
         30Jj82dLCPD4XAlQJ1ny8h6KQwhqS2dm0hX9VbhJZVV66/c6u9PTQYlGwxjBlA51Kzd/
         19DmBQEz2lGwyGTAO6MEYOMoRdY4/mN17AmfO3JbkaxhHXV2dGxEuagwfyqyraLY6YkH
         JV0QTcPXjIF4z1sm7tJwoWvZXRNGRXc68kX8z1WWJogZiCO+TXoM2LkKPl+O1aW3i0ip
         4klw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797049160; x=1797653960;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i2jbamX90vpJK9i9316IWS+TQL1LV6SUvuQyl3c2g74=;
        b=HV3G01bLKa1vI2gTsVQfAziiGcCIvR7Bm6SSQtYG7c3Yz9Wbm+51v5aBi5nbxED9x6
         kYDFLIQj6N1AhPKCWExwBQV4ijF0f1vzt4xNFt/5uwUJH7s0Ja2EXrlSy4MUG3Uqkskx
         iQAzWLQsjT8h44UVr4fIkhwhDU5plIyMAnB/Um02l/4M6FImqdomkr5PLFJVzgTemqbv
         +QVjzhDogwcjcM/ZxKoEo3qtfEc5jcJzI5oeP2uGRnX0I39//ARXoJ5ojwBKOkx+mUlp
         5Z/g8Gpt6mztBfzzGpAZmowGlNs514/nJPrMpWGrxlnzmdKKYVjR0Uo0915EdslQNBWE
         iHUg==
X-Gm-Message-State: APuU4Z/xVEGFZu5O+sRfY9Agl0esV4uwjpbUp9R+gtTIrAOhhiM7rbfZ
	bVpdIifOBcIu64BpNvNSpi8rldEYCz884Vz/Cb56OYBx+uSbpkW6Db1bNRrAqG9Q
X-Gm-Gg: AZFdTZcpxFJEh+rhd3HJ1UdU4fF2ArjOX5UFVJmMwF+11z3pJg9rTOzBKD8dd+qOHP+
	xb82z/k7rS4+RdDNX36GdoDjiuInk7RLf+navdwuJ5BWizgOCES4/8mEjxUQaBEx31DlqCZZ32E
	esw1GTfc6rZUNRXRcruInTZnUkhLAXzjDOem7UiduO3qXGIvJmemkhVeG/3/I4aaX/GbjxMsQGQ
	jUncFT5SF8JqtXK/b8RB35tdfZXSOtBk87XOYNBpv43eW/0faULFXPFW8HzmZ1P6pvi0r8pO7/i
	SUU5N6EcGLfxRFDRp18wqNR7W9OdUY0vXgspYV22et3vaJSa2buYQ9fNoqr7qun66bUDmHBEOsx
	io7JrTqZTLd+KX61ns3usH48HY/SUNg4ZpQ9NHqxJ9EPpgOikXrZ0Wob1OCrQoUb9sjx35gF2GZ
	5qEejbel5GT/3Dm+tezjqn0xJ3ZHqTf3KgPI5+p/DWdRKDnNVRs+Dny4vx4sahsjlFCaTpI4bJp
	KC2y4nE4x2IylRVn3zjdLsXUnC8fycmFkL/s+Ytw7yQV8o95wVsdZXha3vSIIZ1sy04X0hzVct7
	oobwOiBrH2hfN9KSngQOimg04mJFWubBwukuoxb7kk49rjjLo98uAA==
X-Received: by 2002:a05:6820:1994:b0:71b:788a:985c with SMTP id 006d021491bc7-71c4cc24a7cmr3967913eaf.0.1797049160474;
        Fri, 11 Dec 2026 20:19:20 -0800 (PST)
Received: from [127.0.0.1] ([13.86.110.182])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd383bbsm491773a34.11.2026.12.11.20.19.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 20:19:19 -0800 (PST)
Message-Id: <pull.2340.v3.git.1797049157633.gitgitgadget@gmail.com>
In-Reply-To: <pull.2340.git.1795989773.gitgitgadget@gmail.com>
References: <pull.2340.git.1795989773.gitgitgadget@gmail.com>
From: "Yoichi NAKAYAMA via GitGitGadget" <gitgitgadget@gmail.com>
Date: Sat, 12 Dec 2026 04:19:17 +0000
Subject: [PATCH v3] submodule deinit: handle regexp metacharacters in names
Fcc: Sent
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
To: git@vger.kernel.org
Cc: Ben Knoble <ben.knoble@gmail.com>,
    Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>,
    Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>,
    Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>

From: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>

'git submodule deinit' internally calls 'git config --get-regexp' to
determine whether the configuration section for the submodule should
be removed. Since the submodule name is included directly in the
regular expression, names containing regexp metacharacters may cause
the `submodule.<name>` section to remain in the configuration after
'git submodule deinit'.

Change the arguments passed to the internal 'git config' call to
retrieve matching configuration keys without including the submodule
name in the regular expression.

Signed-off-by: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
---
    submodule deinit: handle regexp metacharacters in names

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2340%2Fyoichi%2Fhandle-unusual-submodule-name-v3
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2340/yoichi/handle-unusual-submodule-name-v3
Pull-Request: https://github.com/gitgitgadget/git/pull/2340

Range-diff vs v2:

 1:  b684bb3518 = 1:  b684bb3518 submodule deinit: handle regexp metacharacters in names
 2:  57be79b113 < -:  ---------- submodule add: reject "." as submodule name


 builtin/submodule--helper.c | 27 ++++++++++++++++++++++++---
 t/t7400-submodule-basic.sh  | 16 ++++++++++++++++
 2 files changed, 40 insertions(+), 3 deletions(-)

diff --git a/builtin/submodule--helper.c b/builtin/submodule--helper.c
index e06a724ad9..7fd3bc94a8 100644
--- a/builtin/submodule--helper.c
+++ b/builtin/submodule--helper.c
@@ -1590,6 +1590,8 @@ static void deinit_submodule(const char *path, const char *prefix,
 	struct child_process cp_config = CHILD_PROCESS_INIT;
 	struct strbuf sb_config = STRBUF_INIT;
 	char *sub_git_dir = xstrfmt("%s/.git", path);
+	struct strbuf **names, **ptr;
+	bool found = false;
 
 	if (validate_submodule_path(path) < 0)
 		die(NULL);
@@ -1650,11 +1652,30 @@ static void deinit_submodule(const char *path, const char *prefix,
 		      displaypath);
 
 	cp_config.git_cmd = 1;
-	strvec_pushl(&cp_config.args, "config", "--get-regexp", NULL);
-	strvec_pushf(&cp_config.args, "submodule.%s\\.", sub->name);
+	strvec_pushl(&cp_config.args, "config", "get", "--all", "--show-names",
+		     "--name-only", "-z", "--regexp", "^submodule\\.", NULL);
 
 	/* remove the .git/config entries (unless the user already did it) */
-	if (!capture_command(&cp_config, &sb_config, 0) && sb_config.len) {
+	if (capture_command(&cp_config, &sb_config, 0) || !sb_config.len)
+		goto cleanup;
+
+	names = strbuf_split_buf(sb_config.buf, sb_config.len - 1, '\0', 0);
+	for (ptr = names; *ptr; ptr++) {
+		const char *subsection, *key;
+		size_t subsection_len;
+
+		if (!parse_config_key((*ptr)->buf, "submodule",
+				      &subsection, &subsection_len, &key) &&
+		    subsection &&
+		    subsection_len == strlen(sub->name) &&
+		    !strncmp(subsection, sub->name, subsection_len)) {
+			found = true;
+			break;
+		}
+	}
+	strbuf_list_free(names);
+
+	if (found) {
 		char *sub_key = xstrfmt("submodule.%s", sub->name);
 
 		/*
diff --git a/t/t7400-submodule-basic.sh b/t/t7400-submodule-basic.sh
index 345c257829..f73ef63514 100755
--- a/t/t7400-submodule-basic.sh
+++ b/t/t7400-submodule-basic.sh
@@ -1283,6 +1283,22 @@ test_expect_success 'submodule deinit absorbs .git directory if .git is a direct
 	test -z "$(git config --get-regexp "submodule\.example\.")"
 '
 
+test_expect_success 'deinit with regexp metacharacters in submodule name' '
+	test_when_finished "rm -rf submodule-name-with-metachar" &&
+	git init submodule-name-with-metachar &&
+	(
+		cd submodule-name-with-metachar &&
+		git submodule add --name "(" "$submodurl" paren &&
+		git submodule add --name "[" "$submodurl" bra &&
+		git submodule add --name "^" "$submodurl" hat &&
+		git submodule add --name "$" "$submodurl" dollar &&
+		git commit -m "add submodules" &&
+		git submodule deinit --all &&
+		test_expect_code 1 git config --get-regexp "^submodule\." >config &&
+		test_must_be_empty config
+	)
+'
+
 test_expect_success 'submodule with UTF-8 name' '
 	svname=$(printf "\303\245 \303\244\303\266") &&
 	mkdir "$svname" &&

base-commit: dbf0ae4b031f87a2770f0f1c1d9c7db24354236f
-- 
gitgitgadget
