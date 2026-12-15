Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376545;
	b=fZlrca6NwfhCVxQow81PYgtrtGDaysCEskSOXVkOMH/c2EbSrJYYz1LKcdLE9XMtwX3j
	 ja9aw3Ja2IJoVgRm7MoNuSwb0xTVYyQ7BD3sUnWL8Z4isqvy8Zf52PwoJ9I7GRHY5A0pm
	 CRS7+FVMHTTQkWyEf2+9GSPubcMogV3kfuvm2r/fJyT/7wplDysDjesWWXe+0P6IBAPa5
	 2SQXcq+XQZ9sEWFRY9tIwINZLqzzGRU/LYvXx1joIHz6Zb2GRSrKp+yYwtNLxKPMy79UG
	 lTXl1PvG/U7z++FmbB/eKz+E/cezXqNitxPQuwvAFWaZ9NCvAAlb/9AYvrcq/7rWGXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=045raIvO+F2goNKQOQuLdkXRJByr5uhDEO3fmRZ2T1A=;
	b=G8VYSwSFaExTKLMtq1cvEwDzPMm2qpQplxLQ3VwMMjQda37wEGkHkGSzNXuCUg9g0O6n
	 z9jT4OwAoEVJFb7CvCo0JOkHpF3nnb2dMPUoM8p3l0M52QDiM8o9VU+s5D7DTIOe1jaf4
	 mHSlSmpI8dlOTCp7e/bzxg+fojolme8RnTd4tqKf5X8wIxjSFX4ZDuhOS96eHGMwW8gQH
	 0d+W8yTKmR3Z3xatsOm1cFAbfyLM68g7QUfDdJat2Uzg25CrROZjgXp986naIQcTNk1mk
	 9nAFl1u7L9cO156MBmi8iYWHDX2YdlLivJZdq6l+oGoWEJO8j/F73+VHU972VT2J6uQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=s7FD4CT4;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F373606A31D
	for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 23:15:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F373606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=s7FD4CT4
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e62bd929acso670867b3a.1
        for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 15:15:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797376544; x=1797981344; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=045raIvO+F2goNKQOQuLdkXRJByr5uhDEO3fmRZ2T1A=;
        b=s7FD4CT4fLgjcJgPr81SH2v0WYFEyFz9tS1qTyALCc5HOF4RSjtdXM+7mQ64u1nCtr
         uy1Pg426qZRyidpNbulbN5yk4VLlIRDM2F+XHl7EctJFnUoQ8qroiY+wOI9TuGtkcT9P
         LAQz/klAH8LsGy/ywqIVN7yga8g5IT2TFoSO2SeeAsCDqt+QWMBXVoJgzX5ZUY0NjSfE
         KkPdXTTBPbhZOBmdsTxt7yugQqEW0TuWcy1bXm/N1067RXliYb1ECBjUoXHKOWnaWx6u
         hoh/hVNai1M+KrwXUJeDkLkykeQyu69dHOhFjD44RvBITu2477nFNm86McccwzoRSc7o
         g9XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797376544; x=1797981344;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=045raIvO+F2goNKQOQuLdkXRJByr5uhDEO3fmRZ2T1A=;
        b=2svh+NUr1K67hScolA6uQMSRMz0FDwSucfi4CFSoEKT0OL4thNNs2gjHbwS7Qga6zM
         T8xw5InQZgTWn/NyyNxngqoC/k48NapxVRQvLGJmgRttZwU/LDy/ijkHJASo/PmeNeP6
         CL4usBL9i73lwUvOpZniiXeN1PJwMkdmpeX2we+iuuhd2sX3YQx44nTnFzlElF3mWkHc
         VvnFxKedjrBwF+k2M+7ghTmTUWeam8Xkj6fDk9zjzw8ROAKtaFMFIVteYAiQiqW8czww
         nQoXPOFes/T3UE3fKS+3gxShUJl24vVR/FoFNy/W6SS3Jb1VIPHGXYt8cwagzgKydMPc
         ISaA==
X-Gm-Message-State: AB4q+uHCLrcOkIguPSSXCHHGmk0QPCIjHjA0gCje8kiVgHdHVOcIS7JQ
	2l9lO0fUu/mNmlgwc3Sd09XvkRQRCO5iijhtwV+egwdyYwCbqt0/2NR+Kp835CS5jtl37Yx8zS3
	EucGm
X-Gm-Gg: AZFdTZcMu3xErcleUgr9ixydoh8X823H0WCXv1T5ySSUzhMU5D2fgUjXKBuDPe99dKf
	H3hI/P0+3AlKqU8Y0xHPPdvtzn3P4TAPLsmfvxLzo1Fz6WscZJ8jGd2ZBYMsYhp6N5vnaGNSMGB
	UFyoTy8ldnOuzdfPwk2/hEFRk4Snl0uOxHmMNPmCn/PAWRg0A+BjvJoQ0vxXkOKjRJQFEs4Io2T
	gSfxzuel0lHRGqfS/IRvEfZCvwCligWASiMc8gbRc5hsTXfMhqOm7BnX779c4IfJ4Kwx47XW4+w
	qK1EfYwazoUl0kVUvj7+t+cF56VsAst6wDvtYpvwlLik3Uj2Gh4pwqyShxWILwi0CQT5/URh9Ae
	RITCVSHPc1049uLbnnC1xQcj0nhnxYjZHAPNUzvVna9BTDtdX3G78RQisNpLv6QdYKOogU8x+SA
	m35PCcN3eGTAwnfj6IU/47nQoe3v+1fmywvVh6h3ZONunpHutYcgUCP40RzWxtnGmuWtdYriviz
	5fZ+X/Jyw2tBdxHBh+Rp/QIQENkUQI8poviDk42yW9aFvR81E9uWBgrb33xn+QRgGAMrB2w+Off
	T0cJjlLOJPe8WLGBniQlHzh9F439dLBMoD0Lgsap4/60n3zdytyaC3PwagRhfof6pRfwbgFumsH
	dgUeAGGREBaeBEiOc094LLy9ZQTWq6lYohKrn0L7xRJ9PQZjx
X-Received: by 2002:a17:90a:e7d1:b0:3b0:99f8:eba8 with SMTP id 98e67ed59e1d1-3b94ca20d36mr120821a91.66.1797376543876;
        Tue, 15 Dec 2026 15:15:43 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95dd1sm6177930a91.3.2026.12.15.15.15.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:15:43 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Dominik Maier <dmnk@google.com>
Cc: io-uring@vger.kernel.org, dmnk+artist@google.com
In-Reply-To: <20261124180610.75208-1-dmnk@google.com>
References: <20261124180610.75208-1-dmnk@google.com>
Subject: Re: [PATCH v2] io_uring/epoll: support fixed files for
 IORING_OP_EPOLL_CTL
Message-Id: <179737654293.154431.8428714383279185911.b4-ty@b4>
Date: Tue, 15 Dec 2026 16:15:42 -0700
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2


On Tue, 24 Nov 2026 18:06:10 +0000, Dominik Maier wrote:
> IORING_OP_EPOLL_CTL already goes through do_epoll_ctl_file(), and
> IORING_OP_EPOLL_WAIT already resolves the epoll instance via .needs_file
> and req->file. Mark IORING_OP_EPOLL_CTL as .needs_file = 1 and pass
> req->file directly to do_epoll_ctl_file() so registered epoll instances
> work with IOSQE_FIXED_FILE instead of ignoring the flag and looking up
> sqe->fd in the normal descriptor table.
> 
> [...]

Applied, thanks!

[1/1] io_uring/epoll: support fixed files for IORING_OP_EPOLL_CTL
      commit: 0d19051bc25639d3110b5676d4fed9d6de9c3c69

Best regards,
-- 
Jens Axboe



