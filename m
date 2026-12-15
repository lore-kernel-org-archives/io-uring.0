Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377112;
	b=mRCkXW3fQPV6JqAsrd8shRfPU0CNswNFXFlGb9majlKkv6X+j1rQVS9jU1zl8NOr4orj
	 yuTpe0PRxctJusGML5aNNCAe3inT+5NEuS0PWthn+y+qoalegl272QOYxkSOpsyLEGwCl
	 sXNPV5c5RInREOhOuEKRvte/ry6OLKuO26YxMPmRWLag4V/zkBrUeeYYH3MOI/++y7tEa
	 MrxB9r0c35J/mjEZ7gP4cc0mgb3rOyHv0SYVSwzP2dCDwpCmVRa2H9VNcnelNzLcMUqAE
	 PZ/mG95CJLKNY5BDZT8ePd5jnpyD1qP3AUpzXesaPkeACfCy32tlZtl56mIlh8m7kFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=PIh+W6qqsX9lUvKumJU1isJmnsL5hptEyCYLZ5cdX+Q=;
	b=ZStR3wKNsKJjRWhN1dnpEuI12b3VriIhvQOmTDPlv/1EiMc3R09SJyL0RKRyNCZNum1H
	 gxJw37+wZTZcrZOPcmX/FST9Vlx/nPS8Js0Gk7xYmQlKs1DxYOyifv9FW127zt3QJl97y
	 mptuPOhriV9Cds93zxUw9VhWCVTrqixMGQGGf+zHJnb0MXVhRc1+J5rb9Asqg2/pPJcNt
	 DNeV8o9OWDbYdMD+Jz3jTKqEOwzI554+ZI996f1CemDCoz4X8n9K/cseQD7pk1cUa7mEz
	 QSOleJmUHY4QBWvkdHvCwvjGuo5Or6DYH6cCWFxhRrcRT//eCcpL08jYNZlBRTC8lYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="rpaUS4I/";
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBE19606A31F
	for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 23:25:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBE19606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=rpaUS4I/
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so634197a91.1
        for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 15:25:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797377111; x=1797981911; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PIh+W6qqsX9lUvKumJU1isJmnsL5hptEyCYLZ5cdX+Q=;
        b=rpaUS4I/KKjw36okAyHMB6krHG6rkhReho/pDAgoki0dec0yqAvr5gWLDpArNCu3k2
         VV38pyE++ckGxd5iD5f1s4J5kr6lVUm28Y8/E+x7GtUpU5N/9TTQG6DlwKO/SToL/Ky8
         T7Hn3saKARki0jqyfomkaTY9Yw8ZXhAmqoc5/sp5kucm2jUxu26rx2ZuPqhI/rZAZx3D
         A7S0tHx4sikmDXADnbt2wOUp/JlcDMJi/EBFnF8/3byYJa2T7b06YtukEm9LecviyLd9
         8Y1VesLHCgVX/BHWwNb+HFJW23aW5X4DwJbk5Xaao1ggXPXd+dAO2e/CLG0V469K+05S
         94dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377111; x=1797981911;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PIh+W6qqsX9lUvKumJU1isJmnsL5hptEyCYLZ5cdX+Q=;
        b=cN6wOejjcse9bT8CjNwMljKmPkKMy0yoZh+18GQyeY+7RWZfVBauIdz+kdJobg8O2K
         qHGMFnezFqMn/wsK/iPGwtRNzV6vILslhs+gEnrBGu98OPjf9ullUypCTy6Qc6JoDV7L
         3iZk/dPZINcNiB16bsSU2BFZAW7B4XLAH+ZmZBNYj/JwlENo/Ucz/MobqGbKdCT4+dW2
         2yy9Thbh8fVgp3WYXMLpOf1piKoRJyyHvcvpB+K4jUspM5erLj652UcbUKhJGGl1Rfph
         DNw51IpE6GgYIctCrsLVCCU02VvtgKe4/hiYpOmdcNdFhGcDIYEnAEE+ATwWRYQkDEvB
         vPsw==
X-Gm-Message-State: AB4q+uHYj30LrcRUMRAWmTC8lfuCMnBOAQgIPvXOapeIOqBza3id3C0G
	bfBwQex9uJ1N8+dEvwyMCtgTnWoOzwaa3HDR43HA00t5jJURKNgghnppkEdaBPCx9Oazvizhn7o
	gTXEwMAU=
X-Gm-Gg: AZFdTZeOX79mzzC5Yj7J7bx+6pgs0YiyghYOH8V0TXWZmkXN1Qd6BE/ncHebErECwkt
	8jjZqJj9rZYLESOsJkV5PXerMnZX7eHOSTv4Jj+TwvwUHjdq/an32hOY33DPId6XG/02kBnNdak
	GRZzlNM1vekYdigzGWF6/dSrlUU9kJ9t69tPQ8UB4lQVDLIvbxnYoL7LZTFPMgwJFhqqAy3nG/l
	7QlbjBoue48zRqIyQVtlpWTpE3Xos/HmEKBx46hH4Bmu3qi6aO6ilQgwQwdIGAl//WSAgf6dDo+
	UbD9zy0n8Hlad06ejwzqyaz0zupkr6v74kfR2YmjsV4Jd9n9NJAeH+xx5i33E/NJo3mHh6pSVu+
	iRaAGAAMkRdIJ8srxsNgRoVSPApmkW2MjCq9z+aKpEDYP3AVnYLxAxBYQxByAz5t5m6yytZjdEh
	gWxknCkGRdadQqiXgGstnBMT2jUjXeDyLsH+dxkcmj+5L+qswvlf3zld/jB3IG8NBrzx/UeY3QF
	CktnDDKKnLTs6h1h3LsFa7Tu8o9sR/CLLX//c7xkSGp7yE/NcmvJt2yo0lv+7LeYtLJ30borbhN
	cWK4zZNCQ0gjQnP5nnqC64uHTE8nHXWMWR6JCe1B1KIj3+930QP7C5iklWUI5bCxar7AFslx9gX
	NxufR3JBMsdTn6lWRoPe4WXLMuzdOqs/bEmZdzaBdkGzXWH41
X-Received: by 2002:a17:90b:1d0d:b0:3ac:a521:953 with SMTP id 98e67ed59e1d1-3b9461a727dmr800011a91.46.1797377111014;
        Tue, 15 Dec 2026 15:25:11 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4acesm6220043a91.7.2026.12.15.15.25.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:25:10 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Caleb Sander Mateos <csander@purestorage.com>
Cc: io-uring@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261129224706.822216-1-csander@purestorage.com>
References: <20261129224706.822216-1-csander@purestorage.com>
Subject: Re: [PATCH] io_uring: only run task work once for
 SETUP_DEFER_TASKRUN
Message-Id: <179737711014.161376.1936653675102156167.b4-ty@b4>
Date: Tue, 15 Dec 2026 16:25:10 -0700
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


On Sun, 29 Nov 2026 15:47:04 -0700, Caleb Sander Mateos wrote:
> An io_uring_enter() syscall on an IORING_SETUP_DEFER_TASKRUN ring with
> to_submit and IORING_ENTER_GETEVENTS set will execute up to
> max(IO_LOCAL_TW_DEFAULT_MAX, min_events) task work items while the
> uring_lock is held for io_submit_sqes(). This optimization was
> implemented in commit 44f87745d5f2 ("io_uring: optimise locking for
> local tw with submit_wait") to avoid acquiring the uring_lock mutex a
> second time for the task work. However, io_cqring_wait() is still called
> afterwards. It calls io_local_work_pending(), which loads the contended
> mpscq tail again. And if any task work has been queued concurrently (or
> is in the middle of the two-step mpscq push), io_run_local_work() is
> called, which takes the uring_lock again to execute the task work.
> 
> [...]

Applied, thanks!

[1/1] io_uring: only run task work once for SETUP_DEFER_TASKRUN
      commit: 36efebd418204f390bca76cc88147fb212014452

Best regards,
-- 
Jens Axboe



