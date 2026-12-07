Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614659;
	b=QbCEu9bRVeTe8e8vYl4OVna2xeIbLrmdVjgPp5S0wfZTEkcoSBroEFSTmuAcmmrV7CHZ
	 AQpugifJvlaGTJ3we9gnW+E7nh0HgqKw1ogrS1A19ktX33BDW4XLJwvPpaYRfjzmNgMrQ
	 APBVAVhRp9OEIktwSW4pnGXmSAL8Qne/bPJS3F7gj/DMsDKKX14yEMx854YA8A/KFc0vu
	 mtc9S7B0O/s/L7NEUHqyVhYY7TWleUzKIruXgwI/UVgbYSPj1PV4/omw5O2WhxzW+F6CQ
	 2HbsN2ThxQCQ8hBZwVHC1Mrz6kVy3+p18Oauko4/Z7Z7NScuGYWyKzFpkFjvy0MhFVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614659;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=T63WWvMgdWNFI96U95lYpy3uzkvPsXZ8MMFNpCGJecg=;
	b=rIO2Sd1AFVFsGuJLIxySACOnw1tbLZ6luEAV2/FVDT+zy9bJH7hwa2iWeqdI6NjCUwTE
	 DynSPmBcV7gCq03ST5H4vRcHRoN7ukGBJugDMaSjTK4AthBws9IRam2CXjZ6kn3EvJvBv
	 rC5rG45E2Oy/MjXS+cUzyc9KAXyjPOTQ0uyvcUoH1YPx037Kk0KWq7WwMabvPDTIA7WHO
	 /pE/xdnzI6cIfV/nPwTf2r5fJomdE6sdMPQEiv5EBkjAyzrQaTZMDeq7zlA0OZAj/CSY2
	 cpjVnrhjAzBGqc2/oeG+MiJCAqJpDh2MuTn3Nt2/NLHc4emIiv03kSkUt6gP3tT1u7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=RRkzfgQ9;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E239F606A31F
	for <io-uring@vger.kernel.org>; Mon,  7 Dec 2026 03:37:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E239F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=RRkzfgQ9
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386bd881d39so5235726eec.1
        for <io-uring@vger.kernel.org>; Sun, 06 Dec 2026 19:37:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796614658; x=1797219458; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T63WWvMgdWNFI96U95lYpy3uzkvPsXZ8MMFNpCGJecg=;
        b=RRkzfgQ9tb8PboLm6zXgKz2XzEFvTpw4Vur7RxQUKVA6aWXBId9SFtfVyNpIyZWjh7
         Jntb/9hc3Ry3Yxp+95QLdNiUZ5VyFXyW9LmT6lPYBBu3mJeLyjcCBv49ZW5zJNnS9cv8
         WQcDWUxLqwEF9qpBgEUBRkhswel8JIRP4sfHkJY/JafSIoNjR0ZBXg2a3/Mr3MyooZ7J
         +Tct6zG3uhkG80x8CzJQxu/mEFjEZb1ongagqCcVNdEtY/eXQquq7KahJUJzxxqRB1vQ
         F+mBmGnUtw72GhqPqLHHDua8eGytBwamTpLJXWMbKQ3mXXj4WthHIR6fMaRnvKyUwI4L
         QB4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796614658; x=1797219458;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T63WWvMgdWNFI96U95lYpy3uzkvPsXZ8MMFNpCGJecg=;
        b=e/9IHk7Dovr1QZ0zWS/h/ql+hH0M5q9GwJW+e8WwG/cQRmS6eL8nYJjFbkTwmeUmTx
         mL9r4IAS0siSERc1hOMuNHLEPdLiVDlzHR99OkNTJSygNOcvsaeGZuHsYE4LUPnjPuPS
         7LlLsnGh5fud7+rkm8T4cytrEhIJbbHk6qsMYRy+i/g1cu27ul1h7fp8SvipcxclTIEH
         ol1AO4hoqJS/N+jEtuIr3znc2Dgo1rl++NiWV3Nvj8lOaoKIv5i2FMA2ZTNXma6I8ZJS
         95C1/fXxBuKwy9jyGIq1PGwSZCM+VVvPj10wb32TXPOmOEJc/RwvsXPoX0irkMzwVBff
         5kaQ==
X-Forwarded-Encrypted: i=1; AL+hErE6ey/O4dKKxbts6EPnUb+L6p002OBwmZKQRTArd6xllG3/MnhwHIz/WpcLJvYq955OyPf145HSHw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFYFSaV99n2MRj0ENwiwGdFg5TV0J4GJez0QmauRM1AILoVVCw5
	1RMXfNrdaIGe7W6VjPp2BQA2uTC1JIMeSOGZoHeeWdpgX3ee5nLM6x8+IXtX/GaTeBw=
X-Gm-Gg: AZFdTZe3uMI/qU2P7AlNJHpl0tF+TzGu/KfYE5Vj6QwvKbFfxWU24QnJxaZ1PY8DKau
	1zwrW9dTxzEAgDdGMarjyDBLJquY+IOTIBNVdw/Tpcqc7tVNFOcZ5AhlUftkwgA3eV9WB2mfDPl
	yz0K7fbxpcHCe66msPGpVR5Nrq9nN6IFf9WbPBmMxlCtgTx59BRPVzVzXG0eDmUCvuNLDvH8YYD
	ah8ugOxKOifmYnEbkQZh8P4bBUIcqFH+iyiy3DM/Moy4VLVL83AEugQHCAeiUVC6b0DvF3BNMQu
	5+b6JSfFbOFaXZASmJDQvmFxyFJEYzGs7m4QFnTF5pfWSvGPNB7+7yCmw4SzrZnkb79L3ikvWN3
	b2uvBiQzWHDnvfV46VVCvgFqgLOY9Tkl1e7ndGfqkpVzeY2af+i/fwfhCzgoJF3p9CvPmecVl4R
	FCnjA2c8V7x/gxgjyI60++uXAZC8wl5XXdeIhkVePPqP1GKjPt4/xZQftnm1sWQyhle5gbORZOx
	65Z7o6ED2/8Nss2m6vCZgU5MMSt8dWBwm53m29diNXNmwAkhNgYGc/Qkm0X7JimWJ9mBMWAOKbU
	pkMtMi8vCX20SCsTGm8O9bCX3JXBAix5rOELjGQ8k/fsClFIKHgGS1OuytXdZe2usYbbvDlVhO+
	Exu+9c/wFq3AdmNjnP0FhPDgHmQgCDWzm5jVHaF7bxvP+yi+y+Cpp001NAw5UEhxqLX9JVg==
X-Received: by 2002:a05:7300:2215:b0:381:3a24:1be2 with SMTP id 5a478bee46e88-387520d057dmr14139714eec.13.1796614658113;
        Sun, 06 Dec 2026 19:37:38 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm40309280eec.25.2026.12.06.19.37.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:37:37 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Cc: Yang Xiuwei <yangxiuwei@kylinos.cn>, io-uring@vger.kernel.org
In-Reply-To: <20261206042107.2023028-1-hang.zhengyang1010@gmail.com>
References: <20261206042107.2023028-1-hang.zhengyang1010@gmail.com>
Subject: Re: [PATCH liburing] test/futex: test a linked waitv that is
 cancelled and woken at once
Message-Id: <179661465738.273576.1507863677163025339.b4-ty@b4>
Date: Sun, 06 Dec 2026 20:37:37 -0700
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


On Sun, 06 Dec 2026 04:21:07 +0000, Hang Zhengyang wrote:
> Link a NOP to a FUTEX_WAITV, then cancel the wait and wake its futex in
> the same submit. The wait and the NOP must agree: both succeed, or both
> are cancelled. With IOSQE_CQE_SKIP_SUCCESS, a successful wait posts no
> CQE, and a cancelled one posts its CQE but none for the NOP.
> 
> This fails on kernels that have neither "io_uring/futex: fail soft
> links when cancelling a wait" nor "io_uring/futex: ensure partial wakes
> are appropriately dequeued", where the cancelled wait doesn't cancel the
> NOP, and on kernels that have both but not "io_uring/futex: don't fail
> a cancelled futexv wait that got woken", where the woken wait still
> cancels it.
> 
> [...]

Applied, thanks!

[1/1] test/futex: test a linked waitv that is cancelled and woken at once
      commit: 1b4708767d3ec70de814a5ba064ae54b170a3f4a

Best regards,
-- 
Jens Axboe



