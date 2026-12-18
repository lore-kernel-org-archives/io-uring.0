Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797602878;
	b=p3MdQBVjGbzdY/yxq0AGzxCiY5WRVybv/5qfwEWkSXZGSU/zOQHIqzH3BGEfCbHO3/tS
	 lZKTr5nVogDOpGrBpHTYG45EcKvGdQ9kjQocoJHy9GGpfHVJmmAIuFMvMVBvHQ1BFaOMY
	 EEikIVtuVnp+3Ec5KROgiwwIu5wcGSpcxIbcnRlExhlibPxSebZj3NkDafDG+LhyH9Z38
	 quCK9qmr/xiuvnV/k8WP+LBg1FXHLGRli8jVGf+E7Tpkp0T5kYq2W4Qdgz5tG5i3TNefm
	 plOrbSL7+d714ZxYFqf9L0zfV2viCGHzq2Zw39seVpgODbq6GVm6K8EUoPoFSbt9wLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Ot9RBXJkNpuwiZnNbDP1hPuCyeXo72GULTAFrjBqriE=;
	b=aL81hjIbTwOhz01pS4HjJj0lOLeyYufvZYKQdCkvlu1yDWmhcWBxDNu8gmeOOH0l1G5K
	 dxLmf/5L18rt2pgF0KDvnPhr632gVjloHsRB1omWzbgAIkF0BWGAIV9SvFi5f0Glx/OZD
	 JtY4vuTu5PMaO4cNSUHrKDmb9Gwew6KmKd4q7vpp9UyzgmNMImR0fr5as8xCVt451/kHW
	 qQTcW/qrXaZ0M0gpjQNmmYKBcOPIVjYrFqiIHxblih2PdG3uRI+E0bq2uiD9+sE6OVkZN
	 9ICjNld/BjVYclv4tFj0Xm1ZPZOtNWUyJnwJFifml3QLI9gd2uQqUvFjVJ3FTdBCnyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nATZc92E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27C8B606A683
	for <io-uring@vger.kernel.org>; Fri, 18 Dec 2026 14:07:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27C8B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nATZc92E
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6c9883dbd62so2861848a12.0
        for <io-uring@vger.kernel.org>; Fri, 18 Dec 2026 06:07:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797602876; cv=none;
        d=google.com; s=arc-20260327;
        b=r36eTNdi59SLFrjCjpWtzTGujZiARmKQlEFXXOjOSZmdMXbumMs/36SvsmQhvKSTSI
         /kexh6F1vZ2brZ5X6CojtkshKR+RMJ2WeayR6tl3wkaOJ2qc5S0AxJsoik2B5Oi3nIeX
         xZ78d0SCqvLvnoKYGJ9llFWMD4u83Ds9pEf4ynAGgx9eYGtlwH9IeVhpjAg6G/cQktd3
         NdEDgabFoLddnNHN28JOqj0x6o63bIcLWTjg5y4UnSqsYOkwIRdJ7nO8j9vdPGPMJgAu
         bkOmCgvq9iJIwGg+BnrHMUeGy9RASyHb441Mnb0xTFEd5ZHCxHUF9aJY/ZxSf3wwnwq+
         cmfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Ot9RBXJkNpuwiZnNbDP1hPuCyeXo72GULTAFrjBqriE=;
        fh=jadTxn2SoU0PnRN2HAwaAisReFxzAWTM8rtV57o06bY=;
        b=dd1exMt66EzF8fyLTiSPqWOdwdH5smPP1vQl1Tgacf+fdU0AW2hc53Urqu9PCrhGyS
         qvKOc6lS+ILxMET2OzgEXEICTxI3xBkberc2+JTKDXpsSIvKV4nr3F6RyLNSL9AbwNvy
         Wsm6bmUoMKybUPq2m9KJ7wd4VzGN9puQZMdLZElXnQg+UnbHCB3K1W1F4sDWlXCXXGqc
         8p+5QkG4z4I69w59dlMyqmHgWNlitZPyZF5YgMmp9hSr6sDvdJTLhSn1HVM67d3iqk1L
         E7npB87NirGQ+bFRgeg8z8Ex6L6dYRbwNCVpqZTTaUEcRzNCMWytQEN8EA6enJyD8sc6
         LYhw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797602876; x=1798207676; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ot9RBXJkNpuwiZnNbDP1hPuCyeXo72GULTAFrjBqriE=;
        b=nATZc92EnocClD/XwAOiM+wGll9dk78+VE7dJTPx2C8e8Jy0KTkbU+eOfV4WdcfOiP
         B1rMv/Oae8XMBpzP+Ricw0UFDATZau4ZI6yQABwUbpZoggCjGq8yCRBLJIX5PB0aumj8
         4xJmyV9YrP2sba1d/GMNOWR3OtKjbx24lMHPyKWr/44XI1Xmm4WVewb7pLdY07NkL0DL
         vBWp5v7LNwiglwjEodv6VPCYJTqS5WdVAIRTdO+6qKi61h2yP8MTLodmMs4rgDPLvD1M
         qg46ZkH3rzPydLbtpusD+sBxrgjxvYGQ8kxvy3sv/eYq5mMveCxjQIzY5BIMXhPRgHlv
         rMpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602876; x=1798207676;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ot9RBXJkNpuwiZnNbDP1hPuCyeXo72GULTAFrjBqriE=;
        b=l6fsK4xVvam4Cl/pJoSOpWJ05+YfmGe/JoQfCaydmdmJOo+UY8evrxWnF9sM8QKW1x
         RIEBfDgM4FR4lJ3l7d0n8ra2MVaq90ldnusp4vWROYpzbGeRKuqpQ5rT2ldl8bGwiqal
         nxbTVNsbR5BNWpEqyeGucorrzDstzAli45TfHi9kSE7bFuj+tr+2OpSyMYMATIz8e5Lh
         VIBHc6zk32Vs1cWBPXBm7A0qlyig8Uzj28LWeyrKfpgYPdWaPTyvgztkM/qx8dcR/Pi8
         5mGAkUXTNk7TN+8hWibojvVtGOngk9554LL8v4sfI9z7Q/YEjhIsi0rQ/ALTtzKEoKFf
         MCCw==
X-Forwarded-Encrypted: i=1; AL+hErFLDF0Oy8P1YTllfP+pyTQokU4UCRz+Q+lD1Q9UrqGc4IK4Ic5prIQfAE0aWx0e7JfJjp4Z9TKj4w==@vger.kernel.org
X-Gm-Message-State: AB4q+uGm+tKarmBNWCosa8k+1s5690oqPbV/rwgN++UxTY3jyhsMOe/P
	KZDEkq6chBTYHUoxb3CwoxFvt/hcBn/IO1rxlcTY8Jwgj1Yfd9BeIlF8DK60EyXDe3+1gblDF92
	2R2OtovEPo6TYvK8b1Z174ikqzkufx6w=
X-Gm-Gg: AZFdTZcT3OCvX0WyNzfKGOhqTkzO8I7PfMWhHpLvKdsmidxHPgScn6RJMaAsZLy2yfe
	FhCR/2oGiIEJ9v1Z+lgel0KYN0lkPeLmByz++ZJWIASYgomviMmTLxmv9BvvcIebsC9w2SpvYhk
	TXaIIGhakn5JsN5Mijbcdki/IMYh3Xsl/TaokXO4kIYIHom1vzf0InapoawGLSAbFunXHu2QaAf
	0J5MUdAcUozN8dTaVNjdXcGWpTQQsu3M+awio/AbNtmPHRVw8o8M7c7ydCh27q7ZCC/QnhLvlOD
	Vdqk3xK/ehbacO+YcHkfN5QZ+2AJSq7qI3bagWFo5yit+2kqI7BUt5SYJJ/d6MO78YSkhNjiXWD
	kG0KulmHHWYWU57yn3F5Utjg6Lxb9OYGOJO7bN1fqv7tC2oTueuWijgwJkQ==
X-Received: by 2002:a05:6402:3514:b0:6ba:3738:aa76 with SMTP id
 4fb4d7f45d1cf-6cb3576d1a2mr3478745a12.28.1797602875951; Fri, 18 Dec 2026
 06:07:55 -0800 (PST)
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216165236.49641-1-technoboy85@gmail.com> <gulnztskwjkmdrupnmgaci45iie2nrhfy56qhwb2cxcmwidddt@png77tel5r5a>
 <07da5c7d-c883-4fc5-aa93-1c40842b3b2c@kernel.dk> <CAFnufp2KAY00pL0p8p=rj2tgQHxB6TATonKoOtpCjmMWkLAw7w@mail.gmail.com>
 <883e11a2-6634-4d0e-ba7e-e6e21cecc235@kernel.dk> <CAFnufp1NeUHZ9sV=3a-mmU_NZowr6ecDpKUQdc_vkEf5nx2fkQ@mail.gmail.com>
 <20261218131037.241c32b9@pumpkin>
In-Reply-To: <20261218131037.241c32b9@pumpkin>
From: Matteo Croce <technoboy85@gmail.com>
Date: Fri, 18 Dec 2026 15:07:19 +0100
X-Gm-Features: Aa3M54oURwoZR1sXTyqu1YY3szTrryov_C3PHEOo5v2qE400s5eCLn9mKB3V1Dc
Message-ID: <CAFnufp2BCnVdH6szJgNbP2r62wg9OPFwi6+D8s5tPw7EgWeovg@mail.gmail.com>
Subject: Re: [PATCH v3] fs: shorten I/O that would extend past the maximum
 file offset
To: David Laight <david.laight.linux@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Christian Brauner <brauner@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Ding Feng <dingf3ng@gmail.com>, Paul Eggert <eggert@cs.ucla.edu>, 
	Benjamin LaHaise <bcrl@kvack.org>, linux-aio@kvack.org, io-uring@vger.kernel.org, 
	LKML <linux-kernel@vger.kernel.org>, Mateusz Guzik <mjguzik@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Il giorno ven 18 dic 2026 alle ore 14:10 David Laight
<david.laight.linux@gmail.com> ha scritto:
>
> On Thu, 17 Dec 2026 20:23:40 +0100
> Matteo Croce <technoboy85@gmail.com> wrote:
>
> > Indeed it doesn't, aio and io_uring hit it the same limit, just I
> > don't have a real program doing that.
>
> If aio and io_uring don't enforce MAX_RW_COUNT there are a
> lot of other lurking bugs.
>

Hi David,

sorry, I didn't explain well, aio and io_uring do enforce
MAX_RW_COUNT: import_ubuf() and import_iovec() cap the length, and the
io_uring registered and provided buffers are limited to it as well.

What I meant is that they go through the same rw_verify_area() check,
so they get EINVAL too, but only when the position is within
MAX_RW_COUNT of LLONG_MAX, because the count is already capped when the
check runs.

The 1 GiB case is specific to splice() and sendfile(), where the count
reaches rw_verify_area() before it is capped to MAX_RW_COUNT.

> You don't have to look far to find driver loops that use 'int'
> for partial transfer length when breaking up a long transfer.
>

The patch only ever shortens the count, never makes it larger, and the
MAX_RW_COUNT caps stay where they are, after the check. So no driver
sees a longer transfer than it does today.

I'll fix the wording in the v4 commit message.

Thanks,
Matteo
-- 
per aspera ad upstream
