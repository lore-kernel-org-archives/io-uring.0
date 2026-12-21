Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797891617;
	b=qWroDpdzJuI9nUG/HZCcKo4DMIh64EGw/H6MoxnbN6wvCj40CHiFLFdrxTRsfxkEjK4l
	 OuhhjWGfKJpPa9vkknIi9SkG92LOOqu0LOifTOpDMpo8fNCpU4xrBmK6XxDoiRz/FC6x1
	 oxq2vB4pQIpQ6JzRN6ZxLFqnmlrRLF6KH5mjknMVrQaoX7J6ruQresZnriMnQvdq9DqYb
	 9dCtDg1NZKqVkwkkwZErxpkEQ72pxjRFmIOtx5hOhwu2r4xPWk23Qihs2zLnd61O3sC7n
	 4Yf8snl5N3pT/Cn+7EFbrXoBjgEk+90Yf3NXedU91wrY5wSNQIW7tSzVQrNU8WoEsmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797891617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=jvohf+lL54V8YzomH/rvVf0aTAQ9bZyj/od1OqQ7k9c=;
	b=2kd9Z4pSkbebVk/pZ+v/BDsrZ2ULPalzZuKpkwR61owUX0Kw0O8716idGkNUSQZ/8gD2
	 XkoIcMVjnK0VbIqYmVO0h1nfPa6FXc6DM6otohEyOas7YuVGetM7jrDk57HgD5aO05Ymr
	 2yGaEQvAj8gV0TbOhL+j2vIMpc6wvL7zl1cqV5220nZ9faPm0J5NrP2ej6Z3oDKRwv++n
	 T97fRNIumBSRmLoRb8E+hKt4PIolMpiunzclKpnE+E1hZIF+KqwhZz9UxLEUN67s7c+P2
	 6sTMqJVkDNU1nmhQnuImYm0Moab5M+NFURI4x7mzEWuRuQa4eg6AHshlmfpmJ9FunoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qOMfGhXA;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 455D1606A330
	for <io-uring@vger.kernel.org>; Mon, 21 Dec 2026 22:20:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 455D1606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qOMfGhXA
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so69562f8f.1
        for <io-uring@vger.kernel.org>; Mon, 21 Dec 2026 14:20:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797891616; x=1798496416; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jvohf+lL54V8YzomH/rvVf0aTAQ9bZyj/od1OqQ7k9c=;
        b=qOMfGhXAyaJFYz72Xf0z9efVd7EPOgxj0F/zCMZgI8iWGeQe6ydWboOW8VoebTYnfC
         onGMk1LOFKxKVRypTyF7Z7os6iTgQIPr0+jY67hIA76NJWvPbyh/O2sDG2gFhquXx3iu
         3CWWXKDjA6lV8LGz8hFbQH64wEO6uSPboTMdMmDxWRMsEHLnUlfZKdDu/A1E3boovVNd
         suI6VA9RnWVni1wuQVIJ5lyaisHrUgMa1HO3KQzUaStaE/CojdM2Qmw0vs2n+BOmULuY
         bdiT6zdAve5+lmDqaQHoq1wU9+QAzqv9pA9469sRu7UHXBZLw0YOx1BtlnaPbHNUry9k
         DQXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797891616; x=1798496416;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jvohf+lL54V8YzomH/rvVf0aTAQ9bZyj/od1OqQ7k9c=;
        b=LO1NaMMNoHaWa70q5bOOW2K5e6WstrakAHw6gc8hcE/q9yWOCwNdfN5Vr7bN9GFuOO
         j5P3XeZ16CS0fKb/UOVgjSE7J7mTqXWAsMaMTowr/4Wa4xWLNQoTEbI6hwoaptQV+96R
         1xaeZOTNxMEEHu4jXcmIHcuofFiY/N5PQ3ywPrtqzuK5W31Elq2j+vGiC0drQ3diATQ+
         fhW1YZferr5mgagGYvc4VSWzkNNBi67e3ZYQFXS+Ui2+ai9FG0w61NqjHxTX0w5gQW2F
         RRbK5tEiMwWEWJ7plXc7mIWcFB9+hHOqos2maygPyn3sxylrEvoUnFoRMz+otabc89vD
         kH0w==
X-Forwarded-Encrypted: i=1; AL+hErEIPHJeKzGrrQpg6UTc8s/SoAnij5wdivXhCXPqTTN5Q5XTGVOLwcBwPz/3a2Fkxw7jZoSwnzAwxQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFtgMkfFOWABjF59j0jlQ+Z40Y+o71vNIeDi0WdY9gA25xAqzTl
	n5e6A1kL2rRIpNqF8EJ3/cA0LC/zfJas1nzwDHCka4XDHhS6ERYbiYik
X-Gm-Gg: AZFdTZcX3WMplAoR7qNMgRa3GMyxeNymeqilbxub1N17d8qTh8yMuiZw1v8VT7f52gc
	9eukl/VQGXWJDRJ/BTRNGOYgbtQkyEIttXFnBY5A13PGhdtvNjFF3E4Ue1WpVfAJL6Qx2WdZY8/
	fuEPPo44LC8+7MVwdMKMf1Lq6a/oVuyGD95gk8LGQmw3I4v9PuaZ4yaxiDzzpKgmRW2iKllMv0L
	YK/NkQzgE+2iRdxXzbPb+y6VCvYPf0LLWNQTRjpR4yf5f4PzuUvDjrQR9bSDRztWIMoJsgol9S7
	xDdJF50hknl7SLpHyTXGZonHt4+Hy8Nt3PPdQQvaujpBVAyIBK9M+QY2MqvHA8SsaTdyTL4vv+0
	4b2+zPOu6Jq2iEb1uQfl+UB/ooah+MKjG1P3PlTHmUZ2qO+rlx/ZscUx0MMSMfojyqbPB0Ni/I1
	tmf8dBg3p3rvTAdLawtf/HqPwDjXdDVLlhpHgBgBxqoB9oUfrP50fPaIKOAj4AAeR4mpvY/R/Ww
	R4RLOcNtPAKC21Ly07ZCDdz4MZjURtu0eBfuCAYnCMT7/99v9S6flMw1o684zxJuXYZs1eeRp3Y
	Ho1w7tm/5+unQsza9h3KbTVdmsH6xTKAGPTkW+81TMUP8S2LpTbvJYkh1f+1lI7Vdja1vxwU3Fo
	yvnw8hSOKUFs6DqqVNuReXMgH/TuZDW3Tn2KKeXNBCJGQSaFUEQG77Q0MvLi9V4VBZrSyFGJObL
	Lu16gWEZ5vMRaGEJeCzd46o6Cp
X-Received: by 2002:adf:e942:0:b0:4b7:80c1:11bd with SMTP id ffacd0b85a97d-4effbcc9472mr102415f8f.35.1797891615689;
        Mon, 21 Dec 2026 14:20:15 -0800 (PST)
Received: from ?IPV6:2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c? ([2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cd0255sm19968343f8f.51.2026.12.21.14.20.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 14:20:15 -0800 (PST)
Message-ID: <1cdee8a3-d124-4cef-8461-9100120af838@gmail.com>
Date: Mon, 21 Dec 2026 22:20:12 +0000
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
Subject: Re: [PATCH net-next v5 5/6] net: propagate busy status on memory
 provider uninstall
To: Mina Almasry <almasrymina@google.com>, netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org,
 shuah@kernel.org, linux-kselftest@vger.kernel.org, sdf.kernel@gmail.com,
 bobbyeshleman@meta.com, razor@blackwall.org, daniel@iogearbox.net,
 dw@davidwei.uk, axboe@kernel.dk, bestswngs@gmail.com,
 io-uring@vger.kernel.org, hawk@kernel.org, ilias.apalodimas@linaro.org
References: <20261204231030.3815575-6-almasrymina@google.com>
 <179651566429.3148.3695287259978976134@kernel.org>
 <CAHS8izNbRCtE4-maJPamEM7oKYxHy6QzOddaBtaU6+AMEJCNhg@mail.gmail.com>
Content-Language: en-US
From: Pavel Begunkov <asml.silence@gmail.com>
In-Reply-To: <CAHS8izNbRCtE4-maJPamEM7oKYxHy6QzOddaBtaU6+AMEJCNhg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Mina,

On 12/8/26 18:24, Mina Almasry wrote:
> On Sat, Dec 5, 2026 at 4:07 PM <netdev-bot+sashiko@kernel.org> wrote:
...
>>
>> [Severity: High]
>> The new comment above says that when busy is true, hardware may still be
>> using the page pool. io_pp_uninstall() never reads busy, though, and
>> still unmaps every time:
>>
> 
> This is pre-existing in io_uring/zcrx, not introduced or changed by this
> series.
> 
> Before this series, netif_rxq_cleanup_unlease() already ignored the
> return value of __netif_mp_close_rxq() and unconditionally called
> __netif_mp_uninstall_rxq() -> io_pp_uninstall(), which always calls
> io_zcrx_unmap_areas() and io_zcrx_drop_netdev().
> 
> Fixing this properly for both io_pp_uninstall() and io_close_queue()
> needs deferred-unmap / unregister tracking on the io_uring/zcrx side, so

I haven't taken a good look at leasing, but do you have some particular
mechanism for deferral or do you mean any worker pool? I'm trying to
understand until which point you want it to be deferred. In my mind model,
we have to unmap everything in the uninstall callback because the queue /
device are going away and we can't delay it. Same as why
struct page_pool::dma_mapped was added.

> it should be handled in a separate net patch rather than bundled into
> this net-next devmem lease series.

-- 
Pavel Begunkov

