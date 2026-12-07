Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796665906;
	b=qxcpdkBis0837GUoue8evkRrkmeLyT0kle1pgToHEeuFMV2MewfpTkcdtdNJ1l3xzUcQ
	 kVyjFogHEa09YzRTwA7YBcAnVl9l159XRoSdAuWcBRs2aMFTn4PktqZ1DdugIWSNbiJFg
	 2TZ1xMJbdKpdHxzK6xSvGb59Oni1VX3G7IFnLodMtPjJyYNTYW1ecvCfx3pLjxHyA5Vsi
	 ZC3BlnkK7iH6sYhLVOLJWf7+QZNF62hXIxCV0Xbt6gWdJS+MIojKH4F2dgm4NBomSSL8K
	 Z7RsO9vzv+tu3r4qQsWPxDAWWlydJrQDGexEZZKGY8RHMe/zH9x0dULZ3C/6efOI3cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796665906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=8SnwiCWROQWC7rp82CvY/7cFCZ3VxDU2BncSguvOGyY=;
	b=yrr7sxAxtska4yYijTmQoZdZCcD8A8mx6dFyx2218Ag7mxVnhYpqISexQt3w4SjEHxFx
	 YXUfvHeaMV7hBFMvryNp/faKisSliaP/hvM55fMeMrwch+WjSePL8cYGiE7oseTNqXQ/Z
	 jOmD/nW4uGtseVDRV3MW9TWlvc+YlSNwe32cVG9Vqp5kuV7Y2p0SjdogsmEPocf/5tajf
	 6JaoutD8VErenmFNOOTBZl6o+bh+MVM+QCwehxCNKFKHEF4RwuTN8biMeix5ZNUa2pvHf
	 jewb59WvDPG13shCO6l0OkuTQGUvNzMfRqwsqa7b/Rp3scf5URmcpSQq6MfJZpXDHQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=zLszLFt4;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA623606A33E
	for <io-uring@vger.kernel.org>; Mon,  7 Dec 2026 17:51:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA623606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=zLszLFt4
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-3282db206d3so4072121eec.0
        for <io-uring@vger.kernel.org>; Mon, 07 Dec 2026 09:51:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796665905; x=1797270705; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8SnwiCWROQWC7rp82CvY/7cFCZ3VxDU2BncSguvOGyY=;
        b=zLszLFt4Gy2a/ixnhmoqw0mSr/sh1t7UAPd0uvICJHIE/LQ39dmJ47VSZ2O3GxyTks
         jq1jnWSDVuLzZSqEV90Ke4REc4T1xt2aGhBDpm5Ia9lkOzmxu6F+w0vQuyaz7P9Q2/AY
         IUdB073XiLignVvKfjmMPkFolzMKu2bkukl2G03xikstgNW0HmLLkjeZx2Xjq9NW7F6q
         mRkOU3/fp9pb8ZsfhoxFHmwIOgrHL4X0g2Ll+M4MFoAzdmiU42a1xt44K8rB/Dvi1aIH
         Q6xn0AZnaDKWzqPsLmv+eDc3zgGDikACsRUFR2cdZFB98A067MGaNrKAd/gOTvZsqqLZ
         1TOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665905; x=1797270705;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8SnwiCWROQWC7rp82CvY/7cFCZ3VxDU2BncSguvOGyY=;
        b=1Qj07U2bNOwtX/snpp1gikDvOuyDusnoPF3SNWDJ+IicCBW8IuaAMH/9gFBpZbSFQq
         PcC1ir43xZW0RxyxLthQclAbOM4Qsg4W9045qq1HOwyySl37T+S5UDc2+3gshvwXqZvS
         RM7I1IjCGQbBMLNV1Wn2orRUSdrejhwgWBPJ6EX7u49W4Mgjam0hzbNsxj5hiPYxJcJH
         iMppEaOjz94AONY4Y2nFlayAA3HNG9nLyWO7epn8kV0Hs2aoqWWKUudxpTDZDhdfhXLO
         go3J++TKtw6jlq2BzPlTZ4DZOFXq3ZCI45/pOEV3cXQszQkZ2iP+EQodRBKbA0izox/E
         7rMQ==
X-Gm-Message-State: APuU4Z+xt1T0L4h0p/T2PKS1eNq296EOqmMAFKkGAimTN/YzK/fJVXW0
	yhI19WFfjGKjy4Z98hv2KgORBf+mcxP6/ijUS5nVTNIF3O8DHxpaQHRPwKi+WJRHr2Y=
X-Gm-Gg: AZFdTZcdaycWDmmIJIXQjt8HvxIxCLg0fAMnm+mssedNjgA+hnknq/DagDh53YcXoe2
	5Fnv35DPFsCgR/XRtPCEWHxs8x96ty0PpvLsVoOhaUr5jAOmXXbwt+4WDWMYsG2/Lf6y/MzNChC
	e4T31X7LOoUeCGKgxxQLvc4M5gR2VQEX0fewJx8/Hmlm4BTZx56j7B8lmyZ0KhBgO+ZjM7Riedn
	Y2016hO2USI58Ip2fHrBXGWyrkWYv6VMrN2Sr0ZfmWeuXsunHt17BskA6tOq/unZ5DiABqADlFu
	kMk0OmKC523XXDqOu40Zdk9BaFT5NC9HOjoG92qo9tzJJ0yjEsdU7RWX4HCN55XRj6OC27mwRid
	msKq3hoxfqbDN6sXva4G0JLl8qIWLkCzVcc0sNI2AP9cBaOnJpoWauxzhG0BvGbfKds4HCQJgZk
	9UQOqrU5eMsCgbde/enSljbt1nBIE7/RxaA/PfXWyrFTi9vgUtUUA1O2eeZlGaUrHGExU7ah30G
	8Ic3Mj2e4gwgpPtYGKaKn4yFJRnnzCHQJUI1q4loaMD9HraKm9iYxH3ks1Ntzj4HrMC7W60wGWj
	ivwH5KwK1zHjWWnvFx0WKs3TLxG7U8Hcb3ZZLvmEzbt+VwwkeEdoew2NGWEz/xIEzXxO8ZMKkkW
	A25q2vwqO/NtVU2AXAT5nFw+vVrQI+DNdmMIcsno2zHRT77sO
X-Received: by 2002:a05:693c:8206:b0:382:8358:9e03 with SMTP id 5a478bee46e88-38752127cacmr12720227eec.17.1796665904577;
        Mon, 07 Dec 2026 09:51:44 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c102esm45517711eec.13.2026.12.07.09.51.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 09:51:44 -0800 (PST)
Message-ID: <06f2f1a8-aa6a-4a5c-9529-05b0069b8331@kernel.dk>
Date: Mon, 7 Dec 2026 10:51:43 -0700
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
Subject: Re: [PATCH v2 2/2] io_uring: account the remaining per-object
 allocations to memcg
To: Tao Cui <cui.tao@linux.dev>
Cc: io-uring@vger.kernel.org, Chris Mason <mason@kernel.org>,
 Caleb Sander Mateos <csander@purestorage.com>,
 Josef Bacik <josef@toxicpanda.com>,
 Hang Zhengyang <hang.zhengyang1010@gmail.com>, cuitao@kylinos.cn
References: <20261207083100.467469-1-cui.tao@linux.dev>
 <20261207083100.467469-3-cui.tao@linux.dev>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261207083100.467469-3-cui.tao@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/7/26 1:31 AM, Tao Cui wrote:
> diff --git a/io_uring/rsrc.c b/io_uring/rsrc.c
> index b51cdf8178fc..9b812549d3fd 100644
> --- a/io_uring/rsrc.c
> +++ b/io_uring/rsrc.c
> @@ -839,7 +839,8 @@ static bool io_coalesce_buffer(struct page ***pages, int *nr_pages,
>  	unsigned i, j;
>  
>  	/* Store head pages only*/
> -	new_array = kvmalloc_objs(struct page *, nr_folios);
> +	new_array = kvmalloc_objs(struct page *, nr_folios,
> +				  GFP_KERNEL_ACCOUNT);
>  	if (!new_array)
>  		return false;
>  

I think this one is a case of not even looking at the scope of the
function, this array literally lives for a single loop iteration, it's
not persistent. When you use an LLM to generate a patch or patches, at
least look over the output before sending it.

-- 
Jens Axboe
