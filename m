Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912504;
	b=JVu+DPv0SVgE1yE7OAtI93DVhIMhkYoz2/CyRz9oksnrAKD2ukiTfYWJZEb+LiubvEj+
	 6nt/mTLegfsLVwX+astM0ChrGSALSeZZvnZTB38ML2PkCKC6hd06DxplQR3PTd5c2ZtRD
	 i8HhL5RkCXofvIYTAhup9ut0y2PhdBjOZ0sXryIqZ98D4rZfTiKu0DoK962A4w0wAMzMz
	 4fSucOMpji6irfAQfbvAMgRpPdsW7miM2lvRCtuuA42nW0Ye6puPeY6ug/+UyrICMMs50
	 kI2gVkaID/5pa9OvqGPGIbrxYPCnX5bT10cfSMMGU/F41pojdgkD3TuIFXDnRifJgnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912504;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=KGZWf1bEI5pboJkM7Q5icGLvLG3s0d7E8Jw/pMHRTmM=;
	b=k5lvCr8cnasxMSD+fTCU+ggLUOVYYAZ+xX3+7dwyvYHWIVls0OFA6zYQ4TW3SFZVb0lb
	 7PuuvlS7QIGsUWAub2fviFQ5WoBNivfXZ5jzATwcfUnaexNYydf03RxvheRq3wsxSp4Wj
	 7HVHzn8C6g6pfQRUoTJN/iWJMh16e0rXFqdKM+OovrDZqYpJfWn7vFSqm3HivAOyMuzcN
	 XZ4Zlmb4Vwz9XP1hmGZOMGYLHYsqexcVJJkp7O9rLY+B8jk4fiY2jjobw5u6BsA4u/27r
	 ykC5ij1xESEBGWQrw/48pkSqSA4T+IYVp8NzFpWDtxEfabNw2GIcNYHdBnnWlonanMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=SDLyQB0A;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D10B606A335
	for <io-uring@vger.kernel.org>; Thu, 10 Dec 2026 14:21:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D10B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=SDLyQB0A
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-170135e43c7so312515c88.0
        for <io-uring@vger.kernel.org>; Thu, 10 Dec 2026 06:21:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796912503; x=1797517303; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KGZWf1bEI5pboJkM7Q5icGLvLG3s0d7E8Jw/pMHRTmM=;
        b=SDLyQB0AZl8NhqEVydNWjgwhQ/74Grn52PLjwrw9F1Au+i+bIK0KEKSJ6Xf1aRMiFA
         dJc6hah+7XWWZ+S6OQZSUVlIHbx1tTqgZJPfoTG/QJtGZHbEO5Z8rz+t6o2ZJ7PKnkR7
         TFmb5u7DbSxztT1fGC/j28qj9qJ9BB9OnwjrUM/A7VdCbtzTxmo4fl1wQRm7p3q1ehXs
         MoGGcmCX4QDfCYHzJkS6cqiVLVrRx1tswKvq1d+KG6AOgu7nycdtdVHNeHBaR28IrN2R
         KIdANYr2bE55fRPJVFH6dONC5sMF33+3HcFprqt0froPCO0eTxLPAGcmuihCovzy5izP
         y27Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912503; x=1797517303;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KGZWf1bEI5pboJkM7Q5icGLvLG3s0d7E8Jw/pMHRTmM=;
        b=HsSQicQmSWW506/BlWwCngrPDmnReE4CJTkDYApfoGAltfPKlxdct9A3XCwFx4lhhA
         lVfQFBAYk8I4rwhCdQgLBADV0sGs5m9TlhSg0/WUZmqyzWsIPK+G+tu/mZNqGWXhzfzg
         E4dhju9nzkLIOv7o/Gn7mMsIDEOYHj9BSgTC7hxxDi7cuIb6j5IGnozIbmVrdjGe9ZVy
         k3TdE66SEyRPQgAIfRYp8Pmc7V8+yLSVjR/qE+YyhLxJQsxPnXC+BBm74dAu8B6rYPRd
         0LTVPEIfi7jgGy19WmO+A5iBPsrLqTOnfQiCYArbdDOUICtkgpbLO5K4dmaLK1pwYHoE
         KIzQ==
X-Gm-Message-State: AB4q+uEI8unnPYIY+l+pjAnQxo+btw3tC5mPr6bkhD1U7ohshifoxD/e
	6Ik1blwkh8snQFEwzIi15FFwuA5QWnTYQAxqEW1VaEedV02FB5/f1ZZdlkn0BUjmJAE=
X-Gm-Gg: AZFdTZevPvC+vHccO647fjJyiQExX/TGEU5/p3EtByTv6F+OkWtvA4PhcaCGWQ03rzj
	tW7yQgVmDjh38/LEkD5G+HcV33o6nyJz50Dz85hXTwI7s0VCjlCwqG75NuHgb0K078ZrD945CXG
	i1s/XmX8/nYF4cBgXfWBhs8YfIxvKTNqdiqKfJdjwMt7Dvg9coSEUqg0hMhnLWXGYeeRf9pvXih
	6KudIt3l9WzWwuwCld8vup7r7qMcqrIRbKSj4QpNvkNKz+91nC23RvCsTKUNHHt3tL6E2iRmKVr
	v+eF9U94nqqrIKylZ0A0rTjU44vYm7pc8psWbtAj+vs004DDHs7u7i6cJvGgBoEch3HDa2ioo8q
	PksZCSujl63yB3I5Uirl/EJ1Z16SwuLnlW0Kre161IixJufk1KYVQZb9Xs9fKNe6EEZB7kXopMD
	3NDKhV1VHnPgI/5oCRfo66Zf/vFSkR9cJKgbM4mxa1gcmkYXyCKeETkwux+R0tcEhb6eLZ3SH5w
	0jKeCJfsM9d6hM0jxYnEAQZy+60EqzCvGGNzoh93e/R67cYwI+My1hAT6VyEPq5YFBbR0qvV+qc
	+CELZYQaMIviK5hdqH8Of0Dmrn8Lo0+BPwRXiLkH0uzy7vHhZDIcLo8g2fzl994fx576h7RnvwT
	kjFWXINPvfgqQuK8p1uvnLGyP3qx8UVfSagH//6N6vMfhoSgm
X-Received: by 2002:a05:693c:87d1:10b0:387:5117:e0 with SMTP id 5a478bee46e88-389bc549de6mr6013005eec.7.1796912503358;
        Thu, 10 Dec 2026 06:21:43 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befbcd8esm20297806eec.21.2026.12.10.06.21.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 06:21:42 -0800 (PST)
Message-ID: <22252011-59a1-4270-a06c-05a3cc3dcdd5@kernel.dk>
Date: Thu, 10 Dec 2026 07:21:42 -0700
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
Subject: Re: io_uring/sqpoll: busy SQPOLL thread never reports an RCU Tasks
 QS, stalling RCU Tasks grace periods
To: Silviu Daniel <silwhat96@gmail.com>
Cc: io-uring@vger.kernel.org, rcu@vger.kernel.org, paulmck@kernel.org,
 frederic@kernel.org, neeraj.upadhyay@kernel.org, joelagnelf@nvidia.com,
 josh@joshtriplett.org, boqun@kernel.org, urezki@gmail.com,
 rostedt@goodmis.org, linux-kernel@vger.kernel.org
References: <20261208141559.4153-1-silwhat96@gmail.com>
 <71a05c35-5542-4d03-a709-29f92607abe1@kernel.dk>
 <CAFq9xwXN8byd=sENKeuGwAqPQCjdPXED3V7EKbEO+NKNKA1LLQ@mail.gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <CAFq9xwXN8byd=sENKeuGwAqPQCjdPXED3V7EKbEO+NKNKA1LLQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/10/26 6:20 AM, Silviu Daniel wrote:
> Applied on top of v7.4-rc6, same box and reproducer as before.
> 
> Without the patch: rcu_tasks stall with iou-sqp as the only holdout, nvcsw 0/0.
> 
> With the patch: no rcu_tasks stall over 300 s, bpftrace attaches and
> exits in ~4 s. The SQPOLL thread still runs at 100% on CPU 31 with 0
> voluntary context switches, as expected. No throughput regression seen
> in this (rough) fio test.
> 
> This seems to be the correct solution, as expected.

Thanks for testing, sent out and queued for 7.4

-- 
Jens Axboe

