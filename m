Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614345;
	b=GducPZE8nMMPZaUJ8Ks4jjJnolmrFuxJsJMyGmUQlyu3tHmxfExBRhrvK3VeCKFH16xK
	 kogrdbeEsyRuo4RpouvS7dhX06ZuuOOntQeZYvBoAMB9QMZmjr0LkcE6rd9marywgMJkT
	 0KJzwZnW6S+2SoHPd8H0OIgZh672nVOJE7a17aC40Gsbv5N+eFh0+HNWvwtQhmCKXb/WV
	 N24cC7TOrStsQLZjNGnTDO6snUX91tp8F/3yawu6YmKSVIJc1YSEVBcxpueWM7yrVUo76
	 5fRrpLJlA676V3ecWF2fu2G8983aKYiw2MX/jvgnu+v6WJAq3ZQh0ixP1F2vojLH6vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=B6lKU7Uq5t71upugijOVH5slfE6Yf/kDFPJFk3DpU4U=;
	b=pMTFY5SD1e6sAxyk0M8RXdJzF8Z0UmecXiHjt4lGxx2GeQzkf/TLi6X/R2ahdTP4cX9f
	 ZlRv+WWDG3iajiccDc6ey5rOcOwo5KIVlXSKo9sXhML64B5BQWdZOMO0g3cOBILwepf/m
	 UFRs9gA16VtSpDduTD0MeHkOuMJODIKjeOf8CtVbqyIN6B6zaKEFL8U0JQu6qSRzDfWrx
	 ZTCYj2yW6dKv9v7kYfd8Qkj33it0c9cNZkTwV3nsmw4NTJnSWVxlHWGtADdj+7q80XpCP
	 xwdQsJ1ydCVzJu5tlmNT1meM6yZFVsxUfTLwGdMQ6gcpxhlGVrio7uROelq/t/3xcIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="zqhfF/SZ";
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61DA7606A31D
	for <io-uring@vger.kernel.org>; Mon,  7 Dec 2026 03:32:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61DA7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=zqhfF/SZ
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5d5f9938cso3100956c88.1
        for <io-uring@vger.kernel.org>; Sun, 06 Dec 2026 19:32:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796614343; x=1797219143; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B6lKU7Uq5t71upugijOVH5slfE6Yf/kDFPJFk3DpU4U=;
        b=zqhfF/SZyFPk6AlapXkvmKXzox3SCWmIOTF4JcwJ5PUhCCbpA+obDPuoJVA1F0HH/Z
         eaEF3kxxNZHEjfTaBnlcv0v7aIdocuyMZGFmoVpkazMsyFcxZpU1rbWveWNhzVzNMlpS
         oejOA7vbU7mcp7g4BlPawhaIiNolqrq89BOeAkYgQjw9NJenswqRuBjRu0L1u/7u66Gk
         f5giWwC/1Jgx45xf7xjgtFpKRyPRxqnpkX1RK+TXhcPCC3KfNEnf36adDi0H6xw6Cmb4
         pA4pGGZaRpPsZbTCgHFVUOtOUmeNzF/ZTPx+lyjUnxTlpu71DoMOJ3bi29PADTS+OnF0
         fzVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796614343; x=1797219143;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B6lKU7Uq5t71upugijOVH5slfE6Yf/kDFPJFk3DpU4U=;
        b=iDQMi38XPNSJbc9oKU5IPefPg8gJigIrFcOJ7el/dh1htSUTEeIz96jaLnAJHmcvB6
         Zh35UFce4cq8alBywtDQw9BvNl5lkiiTeoQ5Df82PpAoe9voWaodTs4BkdRMF6boM9g3
         hLO2Fw5Zep0zCaSG8O3/GpWiJVwNJHeknFLJqHa5Ie6D7Qxi6Fl0WNhboFhecWW1Cfgd
         rcgDKN5RFsdwFaZui8IpWQ5GhSXjXDM5JFV9OZwJwLRDWT8i6/Jo2SY+a1LuRtIHhi+X
         aRAVEgW7Rt/wxRxzqE8xoxQmifilkQS5E8mX4y+BnUP/fISp3F2qUEln0CUdANj6i7IC
         aloA==
X-Gm-Message-State: APuU4Z+IbXkJL+/HNNFO5x/jybvbK4+iaAhTIroscg3g5lqzJ3lKCCWS
	Xtq+TDEBEAycrrl33tvHHzYrGH4zlHhhS4g92tulO0Y2phY7y7nPnJctSfBBVc3hgYn7JFJvLy0
	bfV0+BbA=
X-Gm-Gg: AZFdTZey5Durn28CkVKFyCFQlSjukJMlwMZtKvBRFm42OkRed+W+4M9vNkp3Zl8lVMC
	MBKv1UPXTHlR56QlAqtr1VxK8ebDlpZQuzaFwflLbWeYWGAl/mFQstMstL2damBrA+KcmqMv7gX
	6Q7iOgVBBr5idNdTWgJ5z0YyiKcio9oBurKAhmMm/ETTvRdN2G6az+4NGo8Ril07Tf7xaSY3oz2
	fAPwDTDH1B+4+1zpZNPonV414steRJOh9LUZNXX3c7fIo3w0vukX7otkIk5s+C9LrY7ebdepSz+
	x45KvZADtYFBzLUrtlq0++OFDsw/LCavuFwZGdg5mi0NYVXUA0piVitEl6r7y8gqKOyekawWiLf
	3qx5xVWBs5VW4YstGixYqvYYCJnW085LApW7i4HBOksq6/pUKRMtrOtDYMBZUPctmxCY4HMI/pm
	KXxTfSDbk86Mmn4Sa0ge5UcAByqeYydgSepjSUbcIPw191PgAoZ8LzlrcaphLvv5Mo5J51vny8e
	OTv+ROz2QKub1g2rZvsaIQt1hr0xVUnnUMwPXRb2DC2JRjV9ncJgN5Z4Ptu0PmVFFcXmH+kPx9X
	r4KJ95AeDtfK2WiijouqBGIHRJZTKPC6cVc4lI5IiOdQXaDv4EOrWkiNDg/YbUpNpXo/A5RXyfl
	OZM2X6km6DbNvJ6IO9RADJhK3eBDRsJbf8tZutjKWcoD0h7cN
X-Received: by 2002:a05:701b:290b:b0:14a:5284:1bf5 with SMTP id a92af1059eb24-1b5d7103a4fmr9621778c88.13.1796614342902;
        Sun, 06 Dec 2026 19:32:22 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5626sm33220051eec.17.2026.12.06.19.32.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 19:32:22 -0800 (PST)
Message-ID: <54dd655c-e39c-4662-a754-351054af6571@kernel.dk>
Date: Sun, 6 Dec 2026 20:32:21 -0700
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
Subject: Re: [PATCH] io_uring: move drain state out of ->int_flags
To: Tristan Tamanji-Stein <tristan.engr@gmail.com>
Cc: io-uring@vger.kernel.org,
 syzbot+fbbda44f5390494292c2@syzkaller.appspotmail.com,
 syzbot+1348744d623585ce0fc4@syzkaller.appspotmail.com
References: <20261206101453.189637-1-tristan.engr@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261206101453.189637-1-tristan.engr@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/6/26 3:14 AM, Tristan Tamanji-Stein wrote:
> The IO_RING_F_DRAIN_{NEXT,ACTIVE,DISABLED} bits are submission-side
> state that is only ever accessed under ->uring_lock. However, they
> live in ->int_flags, which is also read without ->uring_lock by io-wq
> completions in io_req_complete_post() and __io_commit_cqring_flush(),
> and by io_uring_enter().
> 
> Commit 8c557449199e ("io_uring: mark known and harmless racy
> ctx->int_flags uses") annotated some of these lockless reads with
> data_race(), but KCSAN still reports the others. They are hit
> constantly because io_init_req() writes the drain bits on the
> submission fast path; with IOSQE_CQE_SKIP_SUCCESS, DRAIN_DISABLED is
> set on every such SQE.
> 
> Rather than annotating each remaining reader, move the drain bits
> into a new ->drain_flags field in the ->uring_lock protected
> submission section of struct io_ring_ctx. ->int_flags is then only
> written for rare one-off events, and stops being dirtied on the
> submission fast path.

Honestly, I'd rather just annotate them to eliminate KCSAN
warnings, as there's no real bug here. And the downside is that
you're now making branches and checks in the fast path more
expensive, which is a real downside.

-- 
Jens Axboe

