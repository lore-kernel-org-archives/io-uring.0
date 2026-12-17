Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525266;
	b=2Nnk0/QJ4KWfWYRSeifXMEJzBjVJWS4a+vZkBDvKVfKtvLdgOTm7TPuW6wqOxYlnsKNN
	 r5MofGGfNwMwu9vI63Hop+Z6M457Ap90/ywC7ky+08g8RZkCx5nAspy5hQV6Q89ISLVnh
	 lL0ZHOzMjv17GM5C9jsITROv5aYtRFSbMUB9pJP59drhSh3V3UwZwSnCEhr24TZWVjzJc
	 387ErGrvg+pFtAFJW2+6lm3mThBRW5oHDFqnGYlemUpIpPwoYoSedKghwJ1wic4BbULQ+
	 WPbzuqkyQ3X19ZvDnrzyrjwV8rQdGRo66u9yWWXSu8EIX9i2DKB6lCEKKi1v3oGaToQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525266;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=c94OnZKHAr4z+iTt33BgHqNTkwNyr7YsrKcGEg3xzIs=;
	b=yzvMob2/6z+J8TSUETtMnXm1h9tuDjcNmViKNjLtgcRZwRiRA45aAWzpMDZIQqC8f6/g
	 +jjio0MuD3z+LUfAt/EdwkuUcQo+Z1vyoaZYvgo+aZvx49ESO0DmnGO9CJ/z0OLT84Ucf
	 82LlBkpiF5dnuWA2gdDJVpbVYrbcw1o4eTD7j+VaBvzpTsGLZq0NxBRYVZ0OUTRqK3VSr
	 muIX7iVUbjnPs1zsJjV01V9zFAKZlUyHcnLW4MnmeSZAPLFHBh0hPifXBphtDm7Nly+Ww
	 Os/UZPfBpc8V9fnGq2sf7fC8cv0YYFtuGeIrvjHERwXrqD+dJBCkSn5ArMxJLlAuwKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="Ints/vVB";
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDE10606A31D
	for <io-uring@vger.kernel.org>; Thu, 17 Dec 2026 16:34:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDE10606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Ints/vVB
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-71d96a19c28so438769eaf.0
        for <io-uring@vger.kernel.org>; Thu, 17 Dec 2026 08:34:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797525264; x=1798130064; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c94OnZKHAr4z+iTt33BgHqNTkwNyr7YsrKcGEg3xzIs=;
        b=Ints/vVBblx14YAc8f/fpkwrZ07QPcOX4Jv0rdj4g3EzTvnFaFbgcTed+jgs/KZ7Kz
         YEks2lrHNkbnxbcTwxbWZrmjj+NBrNv5zK1KyCs3A8R0F2gOqEram+NATNKYx0qdIiti
         Eu3nLZeIQYwtTFhYBFvgx+qYO2U+uxtUtp+EBr/zCAizIyd4jxxbpNgKqt9doPegYg8R
         wSjaOKoQwNLKfTGFr34iHgVkztOOBqLaKmjIbac4Xq9rFgoGBScn+AbCnpgGIXExxNlK
         IcqKe5WUhYTg1v+kxJQcIddOzuiEcX5ob7knG0HfqIF3tBm/FlQ75E49DmaU7+M+dYeA
         r8Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797525264; x=1798130064;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=c94OnZKHAr4z+iTt33BgHqNTkwNyr7YsrKcGEg3xzIs=;
        b=eQDyeA+x9W57jB0u2myU634CLqr5VFBBxytsCEcs0jeGPk0Y3ela6JR96cvs4RnPVs
         VSHRXA3ggwhUWiANYJBAMM4DVI6XExpgMaAZ7C19WSD/4ZcypxI7jaPpLddgelfZveyB
         x6N3E/LQhswY8ChiyISPzaVN+MmxbEgdIz87AVtuUixZnm7EIgPxJE5j8zqKYGcW+iMQ
         oTQHHG5bQDKVnkHgmaRocrAd5RVfPWzaTpLnSYWPNhhpfKACktalHkxkxvc5wN3T7VhE
         GcbbRwvIAwgbSzCUqMd67tLXRAHZgGBqzQnh4yciJlU1tjtUpl4va2PFc2U558b3YpCy
         qaPw==
X-Gm-Message-State: AB4q+uHUxi5FjgTwIDXYFdhUVFLTHUTn2wRwdu9lwdGKLGFJM/Q++PwT
	jVvE6XFVfjWeEyugdPQHW8i/pq0slBW9k16zXbUEGg4Ne+u8PHB4mIWMBSYVKfLwmnI=
X-Gm-Gg: AZFdTZcmdNjKLAA8/zfMaoImzlqs7pB34lMJN0X17cg0n5Ns3hVJUf+Qk6aTz+su5Yw
	ftCInG4xN3GvKhOxzx+bsk7DyDzM+OoXgRZ7l9L/QdCRHcltZFc+Cu6OGz18adca5DAS2qCL2cU
	nsGf9/ksOhtlpuGgSn+l1eyKuBUOCxLd27Arc+33vmp2r5fNLXi3NFM3V/Knf2PgeJgpdieXEGo
	P7zvW+Q1jIdXTtlEsQEkKjZ2ukmBPcWCicoMdsi09lBAPeHxVWRy298uHB07fdGsEAOiXe4OlIp
	XpKgHERAnVRNpaPG5llNNQGAfTuxZg/x99Wuf8cNNRWja5R4YkerLKUyWwKK42XiCdMmSGIUNAW
	WtSwTUxSBc8CZdUVqHf6Ot7YrFuUdsPCN1iZDs5EtoN2TxjzTqwRFJ01ZTyD7MMj0rnRHNZhMoK
	LjXqu5nkakkGhHUObIsEfHMOFdJlpHluW+eHtjhfq0cKSuqk+/lIPaEkMWw6A+w+5t92HyMs8Lq
	WkqoPwFRPdcQenrnqrMXTb4rCBo8x6XsZkXx8SuDKncTTZ7ECzBdQaAUItn+cmUDqKy6LQAELx7
	EzOvlO1Znzm/Zi6Sext4d4uN/IMcuzCSzHjnURGCgmReeJk3shX9VRp1ErbI0siyd7kaI8jgVE6
	IQ521weL5wCBzEcT+i0r0szU91YijQqB79qknzXYKK9HAD35ftMMG/N8i5vjTFxJwGMLS
X-Received: by 2002:a05:6820:206:b0:71b:bfbf:d457 with SMTP id 006d021491bc7-725d5324b1cmr1466400eaf.50.1797525264357;
        Thu, 17 Dec 2026 08:34:24 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa2d7951sm8465220eaf.10.2026.12.17.08.34.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 08:34:23 -0800 (PST)
Message-ID: <be9f55f6-78ef-491f-8c5f-933269fd7f3e@kernel.dk>
Date: Thu, 17 Dec 2026 09:34:22 -0700
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 07/10] io_uring/cancel: cancel and wait for all requests
 on process exit
To: Josef Bacik <josef@bacik.io>
Cc: io-uring@vger.kernel.org, linux-kernel@vger.kernel.org,
 juanlu@fastmail.com
References: <20260911154811.646705-1-axboe@kernel.dk>
 <20260911154811.646705-8-axboe@kernel.dk>
 <1797523181.64276328b089fe67@bacik.io>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <1797523181.64276328b089fe67@bacik.io>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/17/26 9:02 AM, Josef Bacik wrote:
> On Fri, Sep 11, 2026 at 09:45:31AM -0600, Jens Axboe wrote:
>> If the whole thread group is exiting, no thread is left to reap
>> completions or care about those requests. For this case, tear everything
>> down. This is basically what exec does today.
> 
> This loses data.  If a program queues direct writes to a file and

I'd disagree with that - you're by definition not watching the results
of the operation regardless. If you did, you'd get the CQEs and know if
it completed or not.

It is however a change of behavior which can always be problematic. But
queueing writes and then exiting and expecting anything sane to happen
is an interesting choice!

> exits without waiting for them, the ones that no worker has started
> yet get canceled now.  The same happens if it gets killed.  The test
> below queues 64 writes and exits.  On 7.3.9 all of them get to the
> disk, on mainline it's 0 or 1.

I'll take a look, we can pretty easily retain the old behavior of only
canceling unbounded work.

> The exit can also hang.  If a program serves a FUSE mount and reads
> from it with io_uring you can't kill it anymore, because the exit
> waits for a read that only the program could answer.  And if threads
> that share an IOPOLL ring exit with I/O running, the exit can miss the
> last completion.  I get that in 48 of 146 tries.

News at 11, FUSE can always cause that kind of thing.

-- 
Jens Axboe
