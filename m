Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798408626;
	b=Wgu3oV807rDZzfP01c9vGyvUQ54vNNjUfLHl36nYb6YHaWVOX4Kyl5z80niWRNZas8Cj
	 N8cNr71fpIdD1SHojoJsFoEp4N0ROB2PMRWMYDiiTHRWD5Kg67MDQY8P0ugZ1ZMm7HcOW
	 iHhOcRNTyFs2i2+5eqwffXZrFEDeuVcAwZGrzZSkWdGL85f9ejqJV4QJrQMcMBo/hQalX
	 GxlhGfRIvRQKsh1CcXq2dn7FdiW1qbw57nmRBavdb71f483rd4Vajsw2niEjUFLBwdjh6
	 FgTEmpN04yyCj/zUlVW7WaJjjxXTI5r5oyBeJG4cwNUh69EYrQQ+hOi1u46iTzsx4eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798408626;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=riCovrsRvVOycs/jHicHt7r4DTHh0OIFgokhcG2eLN8=;
	b=aTWhq0aYDEGRB8HslbIUnNLsWSHJXvFLCVre18zZyjjGrZkZMthg5FhPM+OjwEX6ZwtB
	 QwHWCKKAkIgS/DmALdw18vhYycNe0zQ9a/m/dLCXdfPgYf1332F+slcbbBJmViTT0tZtq
	 qvZcS/8Mf9wxqjyw2hjmM+tOr2p5RySm7XgzDgIK40sLM6VwyuNONLyfxq34MSK5pW5YZ
	 FmM8l9eU+YBk4ycSt8VNvZsfJ9R+/v09ZIA/yZOiMpMNghM44vYscQ7V6iUchiv6V2p5M
	 F+PQ1mYBnvgm8rqxNUCtsJYsrVzudf391y+L+wMOACSjP8jQ7VAQew/23mJoOAJPRbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=B6v4bSEN;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5814D606A32A
	for <io-uring@vger.kernel.org>; Sun, 27 Dec 2026 21:57:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5814D606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=B6v4bSEN
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b7839816d1so5487762c88.1
        for <io-uring@vger.kernel.org>; Sun, 27 Dec 2026 13:57:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798408624; x=1799013424; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=riCovrsRvVOycs/jHicHt7r4DTHh0OIFgokhcG2eLN8=;
        b=B6v4bSENUiR+62YYOlU953Jvcf9n9ushV3yHA39gH9X11Tl2GyRmJHS/QNsm5XCkQp
         Cvq1iyjXvnB4maWpyQDMftHPua0gzPjnut+EM9e15ZdtnPJgWeqDIpuQaBfYGp4HYxiL
         DtolxsqhAmgGSakHxPMPTPx6fkBChWkhPL9KBwfIQbFSuJA9TivB+Mi5regFuAyBG+tO
         /f46NSNEt1rVdLarzgP2tcQ0zrC51oVRthKmJ3/ouo0Ri+jSqijJw8yX1gTszwQaLOgc
         Arcm+1VbcZApiI4Cp4Kw3RMAWamsisGVW+JBzFHIvQFX8PCmclkQ3NA0inmgnB9Bqdud
         yTpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798408624; x=1799013424;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=riCovrsRvVOycs/jHicHt7r4DTHh0OIFgokhcG2eLN8=;
        b=1MnHNUtSW5OZyBmBgxtsYMaCJ3x3m+rbKmEAUS3LLEN1K4SXATlttHkjpHx/AlV4KA
         sR379tpFanNI/+sosawmZnkOFu5hwJMdrDOV/A7mMT3NdajIsaDN7EUJiPXW9RlzZA0k
         VI/5SsRhyyHq6/b7Tl0bBGFqiB6TmmokYxF0n5nXmfqF60jeR7FGpuqRIzxQqwITA8lp
         3nYOy++kjlUD3PtX0sguixpTvwShYfM3BVCXZvzkGe9BHi0fID4UPcVjhYtQOLmPvUHg
         4sppbBAuvBP5U+8P8hS5LWABySitA+EVLzCStiqpp09Xm8vK+LUU69ZVPVKpTyE8AI2O
         YbMA==
X-Gm-Message-State: AB4q+uHeOYs9LQKT7aKXV6LLRHXcescDE/qXMEejBl/eoL5SbSIPyRN4
	GNvlsurQ6t773R3SI+hxTPHjLNd4aP7/eG0XE1fnQycMC160+tWJUamVxCPWd7517Wg=
X-Gm-Gg: AZFdTZcgao63Pixio+ncjBEFcFKdlvFBtMJ7P4+5IfPiq11fUGdgzBOkARm9vc8qaCn
	qOhbKKWEOiqjKCl2b0A7Q6dZqIlmz6KzDnB527in8usFTRLVjcpCMQ6Q4qUt8BUTuko30fx77GI
	WfjBsBBPaidNTGn8ZfeazlE80YkkW7XCO+L0sFShn4+slqxgg4ZZ1XECOzLQLx5q2BCgLS46rgM
	OHf6g0XIHUdMu0lFY3htLE7OUbsHuoV7POud0Ituy2pI3GYgnf7WzLiyyyRYOi7JQy2lys4UXVN
	oHYjF0L1Vyu0RL3FJD3nFVdAQfuDNsdWHiK4dxz1fi3Bjx/ERNltdzE/z1bmnL/uvQAG3QW3IBe
	qWDPf5JyygD1zZUmX6szIfOxFhilC88ZPsn0f9KUgfKCiv1Obooke2vltAR8QJdRU6lJYSnd8Qo
	gqTUunbTCvmMW6B+PufVKYOCbMtNLa9Yl94PoFA/Dy8jOtHscPtutjVO/ZRyYi13lMLgEfD5Ckr
	b6U56+PP3Wr8MbfHYxBhseL9gQIvcQ3Fz1GGQ3hu81EM6xf52e792b4dZk9E6kEWhMYORlKmb8o
	LoToqZ/KpLvC0HOE9jx4wLCZ3EpJRHJqbDcmB5shMSiH2KRcaz/G4ytjtt/fN9AxDUECP9b0N0A
	RBf1KOvnxo+zqQEfilPPKQFs0Jaqg6PdVr1+wE4hhGh9QV9w+Fa+7X17wQgWwoHt5byoOFhFH
X-Received: by 2002:a05:701a:6949:20b0:1b7:5dfe:be32 with SMTP id a92af1059eb24-1c9b76faceamr17306961c88.9.1798408623920;
        Sun, 27 Dec 2026 13:57:03 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm75266659c88.15.2026.12.27.13.57.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 27 Dec 2026 13:57:03 -0800 (PST)
Message-ID: <2a513ec1-3130-4180-b39b-13451d327b1f@kernel.dk>
Date: Sun, 27 Dec 2026 14:57:02 -0700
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
Subject: Re: io_uring: read of a signalfd ends with -EAGAIN after 127
 unrelated signals
To: dominik.a.frisch@icloud.com
Cc: io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
References: <DABBEF41-0309-4039-97B3-C1A935949ECB@icloud.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <DABBEF41-0309-4039-97B3-C1A935949ECB@icloud.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/27/26 11:39 AM, dominik.a.frisch@icloud.com wrote:
> Hi,
> 
> An IORING_OP_READ of a nonblocking signalfd normally waits, through poll,
> until a wanted signal arrives. It gives up with -EAGAIN if enough unwanted
> signals arrive first. In the attached program, 127 blocked signals outside
> the signalfd's mask end the read. With a blocking signalfd the same loop
> passes 1000 signals and the read then returns the wanted one.
> 
> As far as I can tell from the source:
> 
> - signalfd_notify() wakes sighand->signalfd_wqh for every signal, without a
>   key that says which one.
> - io_uring checks the file, finds no event, and as the poll is one-shot,
>   issues the read again. Each round uses up one of the APOLL_MAX_RETRY
>   attempts in io_req_alloc_apoll().
> - After the last one, io_arm_apoll() returns IO_APOLL_ABORTED, and for a
>   nonblocking file the -EAGAIN becomes the result.
> 
> The comment on APOLL_MAX_RETRY says that the condition should rarely trigger
> even once. Here an ordinary stream of other signals triggers it.
> 
> Is -EAGAIN meant to be a possible result, so that callers must submit the
> read again? Or should a wakeup after which vfs_poll() reports no event not
> count as an attempt? I have no patch, because I do not know which other
> files rely on the limit.
> 
> I found this with Claude Code, an AI coding tool, which also wrote the
> test program and drafted this mail.

Why don't you have it take a stab at writing a kernel patch too, and
verify that it works? It's doing everything else already seemingly. With
that, then this is actually helpful.

-- 
Jens Axboe
