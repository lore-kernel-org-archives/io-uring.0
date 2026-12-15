Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354531;
	b=Z72pl7VWCSb37aSVM67m+wpX2YoTrUa4ie9MTBHHfKg6YFJLOUzGQbEV/CvuIGg/bYqS
	 luO0PSw9yjd1G9XLkuEiPr/atSxkSpoJ4uZQw/zQoARP/crpCW3izfgIu34dUoie0vBN/
	 qdAKGLGCC+rtkqvotBcOrafXuhHFYagvGo69mJjaf9ZDbqg6L0LMFdIXmrvL9PvmS9qtd
	 QQEjCrEeB5ByOat3RLU7aYmsZOVLg5yTPRQrK2H1tDiladhEKmiyK8dZ0KlBpRdnXImbj
	 P2WnUKkjgB9VePVo8VCgoh1bIfjNsx6rhZ8TExl4HdWpaNWw4K6ACzXbs9A9qQd984w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=jfA1ioUksl9xu0Obg/qSlFWuNeoNntOOeqCU9B6xWLg=;
	b=t7VxLt134K0GjxyMpeijjbecxT47+9eJIhV3MugC8TKuzCw5j3FVRWeUfsl0vwT9rWVB
	 Tv0KaqxuvCsYJSkhrIkjLUrdDwwQYF0ZxcQazoWDD5nWNzGueZhSqvIuPXORTmB+4UuSh
	 xbSv/CAH+EcTbS6eXLcxvJo+W989HI40E+YNcpUmDpDGBX5c58+kOm9z0mRjzxZpm0R5T
	 ksz28FwKdoKPbhkRrxQnbkoKxdLxUSR0hOLLZvCq7MJ3lE7lw/CbbFN1vVdY/T1W9hyFR
	 gnfOFApJJaBFmBtJxFv9opTQZ1t97qNRayeOG6mbto8BpWBqmhYzV9ejHu5Mu4IbpCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=WYs00zGh;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E839C606A31D
	for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 17:08:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E839C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=WYs00zGh
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-716c0217635so905341eaf.0
        for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 09:08:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797354529; x=1797959329; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jfA1ioUksl9xu0Obg/qSlFWuNeoNntOOeqCU9B6xWLg=;
        b=WYs00zGhB7P3lnF2nnowH4q9qVMCw9EXDNJkSMIQR4y+ysgP4rgljQrVM5htgMnR8r
         GxVGon2m0rpgeQIbOWJE0BhJ68XzPVZe4maGFtpRL9OBnEB8vv/7YUiQn2VZtWq0jVwi
         I0020k8hTm6sHd58OeTbdwnju40hwf7Y/DJWzOQrcgo7ASodUC5VbhLLoQ9oCCBfMuOP
         s9CjQdvFpGz6sGNm5B1OdThCXIY+D+BMFlV0LSsf18uNUDz5YTVm7V6du2iQ9GciM7+R
         /4bZHhhtZFbteaQZaUSsfwp6HhwaVk7HMeQ7grcWPfAP1Atww3VmA2hGgdGNWwJZ5LGO
         E44Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354529; x=1797959329;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jfA1ioUksl9xu0Obg/qSlFWuNeoNntOOeqCU9B6xWLg=;
        b=v8jhfVfXe6uZxjROZvV/lUIs/ahtT3Pcz2UUI04hysOoy8bmxoksrckgHkmHM01h27
         ux3Aupqj02fbQd2qmcLOXg2WzHT/YLmRSm1EH8/oB+uD8Cmm+b0PqGRyfFwqBTijSJaQ
         hXheMpavB4barDHygXgbRQQJkSwGlu2PQgjLMOmatT7N3c+l22S61L4HSdxn1nlr/Lgq
         lL632URouWGX5TFYz5nTpcMASFcb4HJ2K2R4fWcCQ0/kBNTAMvH66hIkm9DtiR9nEZnR
         xiE2N6S0nVCXLYQ7yuOra98A3zCYH1dmUmy70wqMLYkueMupzKXon03ttvU1EmOM5xgA
         ENAA==
X-Gm-Message-State: AB4q+uEyFFPg3rUfri2rc0GJL+30smj9ypw4DaxNDIUu77SVmFY0wjUs
	/GVgfuuXGcSBD7KNyhHKtETyvyTZFlMPXXlpEQpsxDhySX1KLpuubAoQ/arR6+PjFWKBLQff1Fq
	2RKEBL70=
X-Gm-Gg: AZFdTZcG8C2Z5GxKjZ56NI6arVM5QzPDx0vgUf3ktdvXTCbclEuFgSRGnv3pEmaKGc2
	yy7PvBp0WM/hzQutp71lthkptOV978NeCr79GU2ndlSLhPRVbs2SZg+Kgi7s7/bjvO/ykCJ2sN0
	lqKx4MvtsoxnAFxBa8QnfYP21AF1NBd5TaBChdJ8h0OoC1L0V3XGCprkzXRUfP8jFILkt5rjfOA
	FWaPMZxqfRNX4w9GwgiDgTOUYZceUDf3jsvc4uyBlL3xMrdgeuotd0b7jPc9LFEv6WWhZP/l9bM
	apG6DHZ8aLMuSWGh8HbfNdupYPOetRRta2wPqHwhAzRe4Vx89VH9Uo4RcZTZYIiJZeOKh/2we1q
	/rpDJ2X6gFYjdd8PToS6UDh/hRVh4Q0G6OkGsjhmxLUVIELCXr4lqMy8PCR9gLW7CBX7CQJ6113
	UUsY4GSBsOstr5tQ2tHZ3Pc+FW6sIN/2cWRU+Xi/3K9ap2kN4WbqfV7DEA05IL6O4XWsxGQ02oK
	5XcAOq9Y2S5kyURN0XYTHQF8eiiIB0z5jSRGN4W+dr8a7c3bHtAyhHWKdooBkdp0G31//GNSD6X
	kCpDY795tmk/6MsW391GNvN0LEpQ9tGjMS7UapP1Jge6kMdHFCdEzYBEyBUvszZ3X//vRF9y7sA
	bknOu75ioegF7jGVnzMxCRKtGKv+dZNiEDgI8L1vsatxOMZs/WIJD6vUqJJAFYO3JmFWB
X-Received: by 2002:a05:6820:1621:b0:71a:ee96:b2e6 with SMTP id 006d021491bc7-71da6d2b375mr2270622eaf.0.1797354528820;
        Tue, 15 Dec 2026 09:08:48 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bb50e71esm1933623fac.7.2026.12.15.09.08.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 09:08:48 -0800 (PST)
Message-ID: <a4fe0ad6-010a-4b60-bbaf-b009ccb3717e@kernel.dk>
Date: Tue, 15 Dec 2026 10:08:46 -0700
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
Subject: Re: [PATCH 2/3] io_uring/waitid: pass destination pointer to
 io_waitid_copy_si()
To: Caleb Sander Mateos <csander@purestorage.com>
Cc: io-uring@vger.kernel.org
References: <20261215032705.1249856-1-axboe@kernel.dk>
 <20261215032705.1249856-3-axboe@kernel.dk>
 <CADUfDZqEd4S6YDyqFdqJz4HLoBO5p562PD_zpkmF415gUx6mfg@mail.gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <CADUfDZqEd4S6YDyqFdqJz4HLoBO5p562PD_zpkmF415gUx6mfg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 12/15/26 10:07 AM, Caleb Sander Mateos wrote:
> On Mon, Dec 14, 2026 at 7:27 PM Jens Axboe <axboe@kernel.dk> wrote:
>>
>> Pass the destination user siginfo pointer explicitly to
>> io_waitid_copy_si() and io_waitid_compat_copy_si() instead of reading
>> iw->infop directly. This prepares for multishot waitid, which writes
>> siginfo_t into a provided buffer rather than a single sqe->addr2
>> pointer.
> 
> Missing Signed-off-by?

Yeah, I did notice that yesterday, fixed in the git tree back
then too.

-- 
Jens Axboe

