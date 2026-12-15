Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350489;
	b=FhJxxl8XvHPr/QsIpDSorKl4lDqfJffgwmaxodxljoBEvtk7VFeFFAKRvRyjVW2xkKei
	 pDHJtiZAF/BgIiAwDvCEBupVeMXV+2E2pY4sRTqU8zHny53REGRmK1AIb3eFrePtazJZs
	 LGvTqHpe/1t8dbSdZciApdOQs8O2pz+A7SaFA+SrhVSiu0yK8uEc2YgYgtFU4xPgG3P0B
	 Y7t8M+NdiPsym5w0C8TazFtLhaHVXqvv2s4zXSoq4C10pac52/nyair0aR+ljw+vFO7qg
	 N4P6xiJlYNWq46Cg0R/YKlbVAXGQ692sa15ygmNpUyW4EM0joGTLn4tEhIqXem3lSDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=FeBjuTWXqxvi8yLHW1DyuMld6r/KYNXBTsfIKSJ0NA0=;
	b=5fdSBD3qNKmJ1cbiFXKeqMpvM9exeZSe1SCzsYCwZt0L0aHEEpJbeRBJ9sVMIp77/yaz
	 7EpuO8mkJdHuynGUjxUurkhr6it3FRh+2JZ7TntdZJdPrmEkIoUKlth57mKABBT2ejWW1
	 Gtdw3zGyaiat2hyF9mfUSU/xTjwyw5VZSJ95EqPuaadG9qo3ig/WP2hdMQ6mdPOICYidC
	 UHktQw4U/Kin5OrwRd7JowfaZUYRDo/8LCb0JDzaBWwiRaAchIuDBR/LMFwnsaNqBz3Mn
	 xY/y2/4gn/oL1tJ9Royeqj4PtSiLQh+4xaPw6BU8BAFl9RdiRMWBffMrEd/xzrz2WZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=dcEmY3V5;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ADF1606A32F
	for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 16:01:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ADF1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=dcEmY3V5
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-8650c6922d4so372838a34.1
        for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 08:01:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797350488; x=1797955288; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FeBjuTWXqxvi8yLHW1DyuMld6r/KYNXBTsfIKSJ0NA0=;
        b=dcEmY3V5Cb6M4u8kjn/UWlwiyJESPRTIqreCkEbLANMD4CEDinM1WHuJToJefmH8JH
         pEZhgHkE5rhEDXsdNuvT7aL1L5U7eoYGKIIZ+hQSsm9TiUdMZT7r0jPgnBjbdiZ6uDaz
         IthWiwHeZbenL+r4Zd7+i/53BR1sKHVMkvfaYrbjZ9e6wgLRpZqFIhzGwH33PzCQtguN
         Ns8cl7oqVRZtRUdDyauBZ1v00P54/ZshwIhzvR9CyJhh5za2dlMtNcC4JBuGwdm4vtTT
         uBuUGCo+U3rAfCLtPVbdSCu0HMfrRCvv8k/RcPoPTUZ1tZZZ4hMAUGxj9pwshB8seR2Z
         Ms0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350488; x=1797955288;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FeBjuTWXqxvi8yLHW1DyuMld6r/KYNXBTsfIKSJ0NA0=;
        b=eSOHR2zU+SZWaFLsWfPKjMcavCAE82d1v5LGEaCJGS+w0PmdgR9zYEhzJ6qVGVBupN
         BKNuqM/vxYw3yT7hGqkOwnZo+GoO//QH3HCfzjBsDfzbAUNISoQOhBC8hXQOAHqIJcdV
         /wb1gC6xNdj9NtVVVCbXMkP6y1Tx+Bt4FfyS0bR/Fz6thhTEY1FRbhOUWb333NrUAhoE
         QOGbo1HGddkGg8994Lm5VKlRjyWy1A+wEaZlVIfeFwVV1ntJmydsIM8LCa6d2lhK+hli
         Q2U6/BXTzKe5++aSQDTIbERVlto0mjgMVLhtF97kWobi+fBw/FAPjXlnhGTk7TKsysaM
         ptTA==
X-Gm-Message-State: AB4q+uEyjokPYxf67SFu+zP5vKswPMEFUmF8fsR9z9wg0wXq1uUKtmMM
	Vmrbo09tTDs+tt15HlLV3j+6EUwt7oypWFNxp5DOrr59tSv1e6dZTBbjqKUEfGc1tLuwJjDI+AL
	eXOfQYWk=
X-Gm-Gg: AZFdTZe+QWIxtf7JVJ3LUhMWOQLnys2ikCspKa8TSkDHuic0Rl+kXl6Mk2c1+tNAUoU
	/IhV4vUIZP2hTNZt2m/2JSBsgTLW0EuV/GgGiLnFQfSZH/5P2lZhZLwY0QyFZedlKLwn9s00MXa
	cFmCNfhtL3GAfKY2qiVXr39jvXCHJ5KlRIJsOXuCjMxHpywXy2oOEA1iKZFMTPleq+/BaSGOI2k
	8Bw4h4Knv9oltdW0sdPSEKItZJ3viXk2rJXGnRK9+sm145B+toyoyFomSyaZMryeHOt5UIRgmbD
	EIUUuLnavxOXO8XUHqGSEOefSQ9TZlfKIn2QD9GsONOIupdcSAKIaKw7AizZ7Ji9UGP0NFqzah6
	3cDt/mHKb+BECn1sJKjX4yyHXL2Vt1mfnY25gaalvVvVNUhC0uVHxtwA0Ge+jOy7lr8vydA1Jp9
	wbAA9VVwOoLvl0dOfUzMO9KZncxp0CC2F1YqCXPFdruJZRmegcreazuU5xyw+IfGFfW3JCrQZ15
	7Pfe7pywTzTd1cUF2BZfzs6vC4+26iAkLWKDIcO6gGW2c4+smbfb7eFfDPm1kZmtYUY1b1IAXsC
	uVXgHjJEpFRlfPnnrXLso9QbEdPgE5+ZGYZwLj/p+e/Bm8DNRF6d8ZhIUv9xlvOvNZC63nmfKMX
	DQXIWV/CGjXHGic3464yCr2XSf6qZfATloli0QEjqUhArwLI=
X-Received: by 2002:a05:6830:4387:b0:821:a94d:3b51 with SMTP id 46e09a7af769-8657991e62bmr2109859a34.25.1797350488003;
        Tue, 15 Dec 2026 08:01:28 -0800 (PST)
Received: from [192.168.0.102] ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d8692sm2378867a34.3.2026.12.15.08.01.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 08:01:27 -0800 (PST)
Message-ID: <f7dd9113-b500-43ea-8543-0804d4f8bb81@kernel.dk>
Date: Tue, 15 Dec 2026 09:01:26 -0700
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
Subject: Re: [PATCH] io_uring/bpf-ops: serialize bpf_io_unreg() with ring
 teardown
To: Pavee <pavee.zheng@gmail.com>, Pavel Begunkov <asml.silence@gmail.com>
Cc: io-uring@vger.kernel.org, bpf@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261212-patch-fix-vfs2-iouring-bpf-ops-unreg-v1-1-d73c186f46b0@gmail.com>
 <8b826c08-a30b-40aa-983c-4acbd9ff61b0@kernel.dk>
 <CA+razEPsPw5YJ2M1WcVqbOW4eewuynZoCehrk1tNec8h+_RMnQ@mail.gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <CA+razEPsPw5YJ2M1WcVqbOW4eewuynZoCehrk1tNec8h+_RMnQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 7:12 AM, Pavee wrote:
> On Sat, Dec 12, 2026 at 02:16:25PM -0700, Jens Axboe wrote:
>> I don't like this patch very much, how about something like the below
>> instead?
> 
> Yeah, your version is much cleaner -- no extra field in io_ring_ctx,
> and rings that already detached BPF ops skip io_bpf_ctrl_mutex too.
> 
> Just one small ordering thing on ->bpf_ops:
> 
>> +     scoped_guard(mutex, &ctx->uring_lock)
>> +             ctx->loop_step = NULL;
>> +
>>       ops->priv = NULL;
>>       ops->link = NULL;
>> -     ctx->bpf_ops = NULL;
>> -     ctx->loop_step = NULL;
>> +     WRITE_ONCE(ctx->bpf_ops, NULL);
> ...
>> +     if (!READ_ONCE(ctx->bpf_ops))
>> +             return;
> 
> Since mutex_unlock() is only a release, on arm64/weakly ordered archs
> WRITE_ONCE(ctx->bpf_ops, NULL) can still reorder ahead of the unlock,
> and READ_ONCE() won't order the rest of io_ring_ctx_free() after it.
> Swapping those two to smp_store_release() / smp_load_acquire() should
> make it airtight.

Agree

> Happy to spin a v2 with that and re-test, or feel free to just take it
> directly!

Please do! Thanks.

-- 
Jens Axboe

