Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798908742;
	b=xYp4GEN+4Aj7lNlKxvSqoU5yNC+aoOEczM3LQcy/jIyjape+bEsc1eqHnbuk1jHHsdHp
	 UCq1J36PT1D0HSAvKbQegEpUhmlnSF/ZRFTDRmjC8+JPfLpEaVw0e49sOe0c/I4NPoyyG
	 aQxWVxFpwiu2Sf/J0yn/qmzVqNaUp3AsAOLLCM2Trd9pEYVobneRs55ERDo6kriNs5ZrJ
	 P4yjUvfPKcJm2Vk3C4JuKtwlB/BAy5IScxiuvH1VCpA88AWkfdBA2u6RZNQ+vGqmuiD2s
	 +dd/TFVFNbH3xX+XofyCj6hztEN+p68aXqSSjhjjUr+ApHIygtX9s/3MVT6zHtYUvZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798908742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=HagC/tT1HzdipT0tDSVzv0VB20rKYMIgol9yfTao2S4=;
	b=nUwtxGn6X6dcWpMzU4To7uE5gHac1aK37PE7qMAVo+x80oKPZA66wq2AR9iOE0JxEIxh
	 /LTMdhHV3CmfQP7+/xV0VntxfBR/u5f33CTxAo7fQIMvYFN2wCNFc5l9ReXNm8vSSyHGt
	 dzL2mw0CBPCRwLMOA+CpuDwwLXPzmvc34sANPYkehNbi7USVQdridY+IdjWLBQbbJhRg6
	 DzDLOXUrjRtBSzcBGCeB+gORcTs2s14p+vLkri/5VSIHo2eKr2BNiSZRohdw2tZevjVXJ
	 sj+5U2jpJglHo+4jvtzExeMIZkBGPKsPyZr2aPCk/jE3SwnSUkVGD9r93ldS9rG95Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UI3rqtc1;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B2C8606A683
	for <io-uring@vger.kernel.org>; Sat,  2 Jan 2027 16:52:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B2C8606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=UI3rqtc1
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso15570056c88.0
        for <io-uring@vger.kernel.org>; Sat, 02 Jan 2027 08:52:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798908741; x=1799513541; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HagC/tT1HzdipT0tDSVzv0VB20rKYMIgol9yfTao2S4=;
        b=UI3rqtc1oE6uimgaxmMkIx8FdJK7J1d+P/FgUMI/p4/w5O3Kt9MBO4FZTa5TKO2cms
         3VrjA7V+PF8bnHH0GOnl3HYKbQS0E0zh7Pf+vAUHAr+0lyV4Lza86Kuv/DFwL9EtU2X1
         LqTkBISOZnwhSjUCfSWxGOZlYOUqm7uy679Z2Q4naAbggiJx3pWKK6v0U2x4tL1CIs9C
         cTzrOd46wHh1n7rpXsjzJ+vrLsznFCix0ANvZcUm6TCjctP8eLjTMkRgdDSdoKGT/Kmd
         m5wkwCTEB0CJ2BF1YwzuY1gC6o3tkcV8mmeKV6ikLLnDRnlzyCnHMErg0wc9C1X55SYW
         oO6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798908741; x=1799513541;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HagC/tT1HzdipT0tDSVzv0VB20rKYMIgol9yfTao2S4=;
        b=sbYRgVhhc48XLBjRUA847xinIk01g8Esh1LyeKTyocLOH+AkPfkSFRMetyIxVFdfhX
         58qxzPcDaA8MjlGCwDNRnTAZHxQ2DrgIM4cOc7eDaJmmF1nYNWq4j1nGkFa6gIC0AU1U
         ZyE+BV3QUf4Tfa4duT5jsTr8EKEp2v8k9o4n94OoIjqUUQ/y+LjDXcDdOtwtX3WltMm1
         e1DG8vtncjWv8nsceDdFQD+tXosXBjOUa0Ay/ZFYfXOW8zOqRtDik9UiD+WYkNI9UxD2
         OuNNvbE53e6bo+jlXqWrntTcTTUXBLyqPL6zq+mTMnlsEWp65g6k+QrTC31O0L4OdS1E
         XvWA==
X-Gm-Message-State: AB4q+uFKWgDLfiwCkXht9aXiFIoIpdaCk5nY1ghitoLQGx8XsG0jBhE0
	xmEvFrCA7TUnezz/xMwg0OW4ljYfb1agkvEOgTU6Ibgak2/zxqYyAkW6NjMEDkdP5rU=
X-Gm-Gg: AZFdTZdo5IG0E68NF/BLAY9lPxOtW+h7pN3jT7C7xpqxZ+uEXRNGlexYnnXiGa3JmNn
	aQGHlt8j6bSTYLPbV1ndf4BYIG4I9zmAQZr7nrzNopYZedGpeZaLb4hN+wPxchE4QHmwrRvJedq
	sJpe6aLejA6hucj9RxG8pbweOox858fZ5JefL1NkyTkw5N/pDg6vCl7CSnvTzEUVzIWvh/k7yhe
	d3AtP3gMnkNvAK29o62x+v7H0G3nFDI+tghIXNsYIzZjkjbPDAMjcXmgR0TNLWe5UNu+VPtggjo
	b2VFIvH3w/HztkqzW0y6GEJiDIMLia2kcJ27fzWdWFoRRmk7T8oaSbk/xzwU6AtpQ8E62NYV+Pk
	//U4bN0qq73W4q37QnPtD+OFMfbL6c20LTJPHU9mjkkQ5xDXZdEYVVRjKebjsMxS49q2VWUjUnm
	1DvJtHNpeQST9WQ+fnXhqBPg+2cSD6tARXW1eB6Ri0O48h3Xz2znp2gY19c5zwo25MS6yJatxQK
	eWbMPWx+L9lebFVdESz88HGAC4cCuyjwRoFzFhmNcxmHDmzOeEl2ajRkEbIa296YUP95ZUNyIPX
	EgiimtJRWvygRLEbE2G0eqn469Qd/rGkwFG7osHRYuzoRsyH9FNSwiN2aTHCDxvWN1ZNgSkWWO5
	mzkJm3xigMeQZyeBG5uuIIV036ZtYDyqOO2Pdi0ru2Yn4fPXHvuKf0PBQ1flxm1OmVqxq6KAX
X-Received: by 2002:a05:7300:1150:20b0:38d:1c2:d950 with SMTP id 5a478bee46e88-38d01c2dacamr34478224eec.31.1798908741234;
        Sat, 02 Jan 2027 08:52:21 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm115266116eec.3.2027.01.02.08.52.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 08:52:20 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Adethya Srinivasan <adet383@gmail.com>
Cc: io-uring@vger.kernel.org
In-Reply-To: <20270102103715.065f6fb7a570-1-adet383@gmail.com>
References: <20270102103715.065f6fb7a570-1-adet383@gmail.com>
Subject: Re: [PATCH] io_uring: don't spin on ring release for local work we
 may not run
Message-Id: <179890874068.645695.11471363464671052700.b4-ty@b4>
Date: Sat, 02 Jan 2027 09:52:20 -0700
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

On Sat, 02 Jan 2027 10:37:45 +0000, Adethya Srinivasan wrote:
> close() of the last reference to a DEFER_TASKRUN ring can spin in
> io_ring_ctx_cancel() forever, and SIGKILL does not stop it.
> 
> Since commit d2a64291eec3 ("io_uring: don't run canceled local work from
> a foreign mm on release"), first released in v7.4-rc4, the closing task
> leaves local task_work alone if it doesn't share the submitter's mm,
> which is also the case once the submitter thread has exited. The cancel
> loop still repeats for as long as io_uring_try_cancel_requests() finds
> something. A ublk FETCH command whose request has been started is found
> every time: ublk leaves it to the dispatch task_work to deal with, and
> that sits in the local work list. The exit work that could run it is
> only queued after the loop.
> 
> [...]

Applied to io_uring-7.5, thanks!

[1/1] io_uring: don't spin on ring release for local work we may not run
      commit: dcfa15bfa9b992761e138bfbfc6ea5463aa2d814

Best regards,
-- 
Jens Axboe



