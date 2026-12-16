Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424741;
	b=f/Ww9SBsyMckD5s/lS8Ek78/JyxtgQZ62RHr/V6Y1AJmK6e0lxRn2eSLdAvyAlpS7Und
	 X70vFbGvhMrIk17BvyF+JmlWaWMLaWYVPnuIZwkREbgy+VCEDhllklv9G+jsBrCSiAnvp
	 CZJsS/1F9R6Uozdx3ZxKISKDJHkZjKqg9JTgehqv/fUqrVPtFnmCF3r1hgBf0mCNDgtjI
	 RiprVM856b8tJ4gLmUMU0JsTZTorwelDW67J3RfPoRTPcoyU2wHFtyw8kMmEVZb6beVS+
	 Pt3QdlqIYlhx+e48sJFedgvhlHoepM6HIo8kVYWdTO7HJrDjz4FAN2XEYLOdtZXlRkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=/+gxrlMAX0w5shUuiZ8UBVwy49Z1xvt+erve3APBYFU=;
	b=rOg6cYoqEWjbdG1jJLPx0CsePnbWZi6qiPv+6Db2x0YNAkhaWPfFcPuwEduPCQFntjDH
	 ZRGmAwCs+5fu7u5G1cC+Rc761O3s7YDn406EjKdr9CMbgYsKqqGPHBPutp2aG9IjlEOzO
	 cJyfndaLosM7GOuiAFF/ADaxfVyUmqS7ioymWBGDgL2hdnN+lvY1Nr4aGvQpGjaErRrtt
	 LLLFX2Y4VmZgVUVuhb7lAezrrjqM8Ea7dC2LXqoZTdUH66+nca4Uk1GkvYDTypO/xQOf7
	 olf36hBBQWctL1cOHqYU6buQ9rzkua3lEynCjEqHhGQBySrYgVILSORq25oKjwOHr8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zZ8kYNmS;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 752F4606A31D
	for <io-uring@vger.kernel.org>; Wed, 16 Dec 2026 12:39:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 752F4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zZ8kYNmS
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so18975615e9.1
        for <io-uring@vger.kernel.org>; Wed, 16 Dec 2026 04:39:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797424740; x=1798029540; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/+gxrlMAX0w5shUuiZ8UBVwy49Z1xvt+erve3APBYFU=;
        b=zZ8kYNmSv7KiaQno8nYHEMtf4UnO5H/J5RHeBoE7wpMhcz+cSkD93KSNsCEeLGUSGu
         HAVeZIdIZfT2kTieWW5cG5xoLCELV1ygxc1soa0/NCqcaR5RYDE4b6O3NyRiVOsaNYYW
         QqSNfCbBSh5Ljf9eFmI3tDJC17N65bcQxvukvP5QgmEnBgXDIUM+t6SYze+6VV+W8whs
         st+Ns9A8g8dzvCSj+UuZCNd7JIGUEE1ORk6GlyH7wE2IGZoZ5G7sNcFATfznO5f2JbR9
         FNqUhbCJJ7rU6zE/8DerE7F3sHT63USoKQcxo/zdNpj9gP6bF09pfmcAW8cpGrIyfT80
         MNLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424740; x=1798029540;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/+gxrlMAX0w5shUuiZ8UBVwy49Z1xvt+erve3APBYFU=;
        b=xXwsLwVQvP49vpMhU+SBFdCExm30+MiAdExCOGQ4MFxmjsbpV25+BuJbZMsJYoNQ0C
         yg8DlSRt6O33Cj/JAMkxGm1CbXYGg9sJM6U2c8u9+yALZWwtveWCA9vINkMfUWT6VrIi
         /XBL6k34I7P3t8rc7j9Zepb9XUcP7bQiXHROs/+YLLDKhEbwu579WYk0U8vdW4qWw/Q+
         3Z+czw7aTOEvNSCIvw0JFGTrBiCtg4srBASS00hTgRL6+s1OxM9ciZ9jmgnH39Ti2pKQ
         Bdgcqb8N0ld7mJP5+r5X+SVSgGxWzGZ8CYsGMWmEAp7dtKhFppQCFyVuOvVs4aRUP4Sv
         dzoQ==
X-Gm-Message-State: AB4q+uFg4gxn4lgLHaJ5mKA0STHt6NgvwHEoGzoeLYsH53wJ6N8SQ2SI
	f1DGv5Ttd3IV2bgoYIHZu6PzmxyymhCziBZ/QRbVZ61anE5GDnJLoFFL
X-Gm-Gg: AZFdTZfCrJr6sAtGx7xke8P3dOP546C7mRU9oWCCEnb7PHZwyP9w/bSS0SII6w24sIf
	gf0kCBlKaLecZoJpMCc7p0Ii9jZFBkUYNYF1DbnGvPxZVGD3LeTp4s7qtxPecng3NkUszKdWiT1
	FHbgqVX+QI24NDKw/aGnIOIZ/YTRheAcOA8n7xhXmnzCWcGtuJrVMSG6xZXH8UTUmAwHKVID6mZ
	WneulbMY71zlYB8nYSihIODEGnY7qViHheVgEKZpaSkbAWFJCEkTTMgWhJk9Nvd6DCC0fzVqBTy
	JlZ8HMMecoUBCniIoC4xK8oiPl9p+EgpzuyZuApH4p1xqpJ0PONCU73dm+JxgZ2ItWrY5P1UYXX
	16aNI6arNIS3EgcEW+BZjySDpBeY3rB9zT8PvgBZ/chd1GGOFV+RXLuKkPuDeqeHZfqAzcaB6G6
	XU73cL97IaobJymyicDePvWJCo9jwYaixdjdnbHR03hkwOdyXtiNPUvDlxlWY3/3hiNZknb9Q2I
	RH8WR4CNDcFozN1HSj1EelYNQlKBAsshsCwrbOKbMJRc3KYy0DmRel+VBoyRhh1eQgcBg9fVfr8
	Y/wBTEXjcsj0rX4bPcmGnrLAM1idT1gITh1SL/eU85GB4wUpdOLNgHCUCTPbaq7h3WCyaj0wTmy
	C7s71nJUVKctegYrubV5akzmGTA8o99BoXtheyGaQ6hQCrRRSLA0C/IERn4JEr9KPiSlj2+SbWe
	5LMpW9bh65ME1NMYKrcngae6v2OJqnuqUA63zCHIvB+hHcNQ==
X-Received: by 2002:a05:600c:350b:b0:4bc:2f0e:b8 with SMTP id 5b1f17b1804b1-4bd9324d5b4mr43823265e9.0.1797424739701;
        Wed, 16 Dec 2026 04:38:59 -0800 (PST)
Received: from ?IPV6:2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c? ([2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e600sm5236152f8f.13.2026.12.16.04.38.58
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:38:58 -0800 (PST)
Message-ID: <5b8b599d-c8f2-4b12-8918-8eb68da90e48@gmail.com>
Date: Wed, 16 Dec 2026 12:38:47 +0000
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
Subject: Re: [RFC PATCH v2] io_uring/loop: add timeout support for BPF event
 loops
To: Jens Axboe <axboe@kernel.dk>, Artem Andreenko <miolini@gmail.com>
Cc: io-uring@vger.kernel.org
References: <20261215234658.46299-2-miolini@gmail.com>
 <179737927372.184562.16446953923492467686.b4-ty@b4>
Content-Language: en-US
From: Pavel Begunkov <asml.silence@gmail.com>
In-Reply-To: <179737927372.184562.16446953923492467686.b4-ty@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/16/26 00:01, Jens Axboe wrote:
> On Tue, 15 Dec 2026 15:46:59 -0800, Artem Andreenko wrote:
>> Currently io_loop_wait() sleeps unconditionally until lp->cq_wait_idx is
>> reached, local work arrives, or a signal is pending. This makes it awkward
>> for BPF loop_step programs to implement adaptive min_wait, batching
>> deadlines, or periodic ticks without allocating and canceling
>> IORING_OP_TIMEOUT requests (which also pollute the CQ ring on expiry).
>>
>> Extend struct iou_loop_params with:
>> - @flags: reserved wait control flags (must be 0; non-zero fails with
>>    -EINVAL).
>> - @timeout_ns: optional absolute wait deadline in nanoseconds on the
>>    ring's clock (host time, matching bpf_ktime_get_*(); 0 disables the
>>    timeout).
>> - @wait_res: read-only output status populated by the kernel (0 on event
>>    wakeup or no sleep, -ETIME when the wait expired due to @timeout_ns).
>>
>> [...]
> 
> Applied to for-7.5/io_uring, thanks!
> 
> [1/1] io_uring/loop: add timeout support for BPF event loops
>        commit: c4d70ebc3d91fd8e0ab50bcb5cfdcfd06c50215c
Let's hold off, I'll take a look in the evening. The reason I didn't
push through same approach is because it wasn't covering all cases.
I need to dig out what I had after.

-- 
Pavel Begunkov

