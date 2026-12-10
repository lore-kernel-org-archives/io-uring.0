Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916482;
	b=wasG35wG88cP8ir2saMIhRPKJFoOb6lIVzL2y39NFGmVRkCbslTrPmKw9eteDss4zqoP
	 aDhsCy1IKI1kJBvBjCQiFwDetrAKeQJ2JLCmdUhVS6U/Mcd0bNLOIyvfeeU24aU94nrEX
	 +d70j0v3zJPToLrOXMPfo9o3haKHbYpXIQa4oGOpXUiCTXV/ouhx7w992UC5SUBgxho4S
	 SDSga0oemi+HxEOTMCRA/m3X4VXYqnsqUWkkrYI4l3cMnIzsJVDacPSlh8wDnKK/RGdAT
	 8KW79/lBFgtR4jkYxluYOPkH6hKypbrveCaRD9ufXtrHI3cukWnOe2wTxfzh34TLRoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=j3DL/xwkz1MNQp9ZXgRKtOvnOSi1m0hJU7F3HBOP49o=;
	b=cAVf2w6VzNrzW8eUyG4iB/bUhR37ri+bQflByp6mRLxE6uWadNWbppm6pegDHlIuotVp
	 O1Pj54mMVvq+5ESU0rcunpGbLYnhowS5blIoFyp5yN2iX6pCfG4uVkNUGw5DJT5xSP0EP
	 YyUWERaZwmHfxyeXPAKOUk16VHl0ni4EAPDD82KnEwvsdvkaCi4a2x68OoYqxvtCr8HuN
	 iFjlmoMlHbshM8hh9wI/S+WmpLni73YQgcXm7I5hTnVQd9OsE5D4VUI41XAw5WFc2uzP6
	 aRBTbmBiaUGGBQFVu73E4a4+gzNkASoocRDNgls/B1KLtm31BNz6rt4Y5qTGslU1cUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=OoYohL79;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6220B606A327
	for <io-uring@vger.kernel.org>; Thu, 10 Dec 2026 15:28:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6220B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=OoYohL79
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3866a784546so3276698eec.0
        for <io-uring@vger.kernel.org>; Thu, 10 Dec 2026 07:28:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796916480; x=1797521280; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j3DL/xwkz1MNQp9ZXgRKtOvnOSi1m0hJU7F3HBOP49o=;
        b=OoYohL79R27j0gaHR+o0pnp5CriugRDfpfFJk5zxR+mBTTiRYIUCkPTECnhWuQ4H5N
         SCWsBA471WRKWvUFiFMA2iOa0MyWWRs9dK7jZTAjlx+hClS1PsJQiazcU2ttQPbz2wjT
         R8D/OKPKdNdeXVeFS+9qiLqmNpl4+E7Kw4flD27T475jBHA2W7otz/i2kGyWsv+rQolP
         EulmsZeV81DPbT7HT8WWl5I07ZB3BKaQoirf1mwa9g0NIN3ybWIhDqjLJ4i1oj1G2r3O
         DuqePZcm7qjS0ydia2MS3KsW6SglML4tZ1C1dar9USIXBVG8w1Yo/UYGSglbgFSKH173
         TM3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916480; x=1797521280;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j3DL/xwkz1MNQp9ZXgRKtOvnOSi1m0hJU7F3HBOP49o=;
        b=ln04mAfnBG2EWteTZrGDOLBkZeOnAgL0aVkwNX1RiaWknAJpOBybqWgCpqQia+xnTa
         kvZ4O4El845Gh/++fwZR2F4eEAAaw2PP14jwahu5JHmHvst4Y/ISWL9x/bXl130r8oLn
         KzG9AVroZd2+BlWj3b/5YCPTiBq7sGWPNvcnucoyQ5d6dyHZWRxlfgevJyXlRRjLOMpn
         zYt3z64rEgnBVUT3mXQj7j6w7DndAOBSmKwgcBrRUIu9KLFZH6QQnDHzC+obMKm9Vw45
         +IoLlYpW71bb2gQBadCY0AxKb8BuTBmVkgUA4ETECQc7UJocvWhzDFv5qDhZCReICqAw
         wgvQ==
X-Gm-Message-State: AB4q+uEu2+DK6GVrhYBIxgAFVH/PKpfn29rAi7SPIhIBtmwPvuorXixB
	edLY4PH6bEXEkF8LPXYRzDM8ERfe/XWt20miTiY2LrNLouMVX5MwI+x6f/iEeR+wcQ/b77egcbW
	ckYjSbDo=
X-Gm-Gg: AZFdTZeDnDugmwGbmQiG2GqKuzMT+VF3/lEHrrawMRt8UUpRl4ZLOUywuxDkh2uhknJ
	vY3nzR/MGKxl9wzr64eX4a7oOD56236GoHNBVDlo1H03F5GqdJLDePZN0iwpQasbtE6kiLzLFY6
	Nqr1t47WSJ6AssZHqGiHBTo4fV+X4E35dm7PxPEcP+djfk5ajMhlT1HNkwZZgMbc8zFbQgw322X
	lbCjz8UGR+oEr4UfDoCnNvl1IJqWj5wyEkKUXEpIH8kEltud+5qY4WynaJWSET9aPIVAQDrmch0
	/vcxFJUtFf330JJY8CWzJEWaUPRBP1egowIYbMnMjsgUt4hD7+1g7S/aeFbcHlWA71mwiECALvo
	U88IiVxXaI+Y+wGom7gqmujkpWTJM5hht4tOBvc+Ykrnj8D0Zh5qjGTttXgwMRc1TRlQYF/ZEh5
	etHSECTLxCP3LSz4z5b6LVxh0IkRLiNzT1l7Gz152eQZRjMb6VLigwlFPdYRQlsXH0NZFCDL0yQ
	XU7jQMUNHSUxpaoCwMomaDYF6AF5D0jH97Tb/xuFLWFgY+PR/NSdbRIi1Fd2orZfVMw29kTgqGg
	FzV8dDLvUrTOFWEy6LKejHMWphsj8WokktcQoVobxqZe9YBnD8sepxjI1E5vrogZr3pXZtJ+o94
	6Y2QilNsLkX9anhcM222F8teUEO9dBec0wOtJKe6Z33CmW94+
X-Received: by 2002:a05:7300:6c2b:b0:389:ce78:a404 with SMTP id 5a478bee46e88-389ce78a5d9mr3687721eec.25.1796916480247;
        Thu, 10 Dec 2026 07:28:00 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef98e94sm18346543eec.20.2026.12.10.07.27.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:27:59 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: =?utf-8?q?Tom=C3=A1s_Senart?= <ts@perfloop.ai>
Cc: io-uring@vger.kernel.org
In-Reply-To: <20261210-hjct-bundle-exhaustion-v1-1-d2cb10e55d91@perfloop.ai>
References: <20261210-hjct-bundle-exhaustion-v1-1-d2cb10e55d91@perfloop.ai>
Subject: Re: [PATCH] io_uring/net: recheck buffer exhaustion after bundled
 receives
Message-Id: <179691647961.27434.18405792195924716336.b4-ty@b4>
Date: Thu, 10 Dec 2026 08:27:59 -0700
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.15.2


On Thu, 10 Dec 2026 13:43:46 +0100, Tomás Senart wrote:
> A bundle preview can reach the published tail without consuming all of
> its buffers. A short receive into an incremental buffer can leave that
> same buffer available, yet REQ_F_BL_EMPTY ends the multishot request
> without IORING_CQE_F_MORE. A short receive can also leave unused ordinary
> ring entries from a multi-entry preview.
> 
> Validate the empty hint against the committed head before ending a
> bundled receive. Keep the ring check in kbuf and leave buffer consumption
> and the other receive completion paths unchanged. An empty hint left by
> an -EAGAIN attempt also no longer ends the request after the application
> adds buffers.
> 
> [...]

Applied, thanks!

[1/1] io_uring/net: recheck buffer exhaustion after bundled receives
      commit: 493c207696962f0914aadeaf14ae6e423f34bfce

Best regards,
-- 
Jens Axboe



