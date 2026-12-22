Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962492;
	b=LQFA4AsrgFTDtNd6F97c1p6BW/NVWxDfyg61whNc9I+VS5GxeTfmhk+X5drpVgA81ASd
	 eCuLwwjDjp4+7aVSJ+oo5p7X/JIV3vqsfI+R6AniJmTsWWvU98qNMDe9OEZGlb4q3UNoo
	 wfX6CJ7O/bc17OKvgaUe/J9YRwMP6W2ec29ZcnJLEUtgm0qHDIoyRXKASrDJA8kmSwRe+
	 k2N3DTOpk/ZXJcqU/U1Wca6ZB0CvZbckXnWlP7jxVOw7dFMF2XNIHgLiOHNix7sNwnKCu
	 +5F5YQOLu3le4B3Pql/2LOdNkWfNweqgtPcaJmfXd9axdmrzBxUosDklP96M5WQXDeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=vHU+Z6nqNF264PajBmLNfV4qK6pfNH1EtymvOboPDag=;
	b=mOWNfEtZhMmHfD3w2zkh0xB5amL4MOXPppDRsKKFg7014qyI42ex7y2rTaRM+jviau7a
	 IDRnW2tx7TsSiEuQdx60yqV4cbbt6w0L6synFfahXHtO3JgCs25NRAt4hCQHd4HtQUNU7
	 13fsEFS97xWLVB+X9LoR5S4Qb/g0kQ4xoE+EZ1KVgiShY1BDHiiNvB1z7ebqFHJWWbzgV
	 tLHWg6TVfbdL2ZSY/8wu4f/xjXWtrGS20oorfoQohb9RBsKlChnhpw7Nv62jM0io2MM11
	 ogiaEYkEK6s/iT52FsYrov4wpk9i9gxpp7HD/aBH+Nv5Sh0K99GMcDUAC+e/778kZSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=cw0+XKGg;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EEAE606A339
	for <io-uring@vger.kernel.org>; Tue, 22 Dec 2026 18:01:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EEAE606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=cw0+XKGg
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-33fb4680717so2510697eec.1
        for <io-uring@vger.kernel.org>; Tue, 22 Dec 2026 10:01:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797962491; x=1798567291; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vHU+Z6nqNF264PajBmLNfV4qK6pfNH1EtymvOboPDag=;
        b=cw0+XKGg18L02DMBLUopEtKk5Ib9u3bXcOxHYeH51CEpR8dTNl2yPKdaKPTIvNWR88
         FHkMEPPnUDi3NnlNb0dDhVW4MMRAyXEFlFw76gd5G7aizfZD7Ym+K5aJ7HkFqO3TWkvt
         JUN+k/GagY7BIU8l39zlxZ7h7mwK86eXqnE9VLNo6/PocdW8JOtzonuhpZvmwHkvEAxe
         ciTF2w1E9VhOlBBemCklHbTyolAyaEfAHkveJY/y+3dM+vr4Rittg07JrUk5AfTGN2t6
         k+M5SwXQ6ag1jwLcYKP+BqCp7Gb8n3i/EI6YKzWLN/KQBJ8Uq0GWFJGMCM/VQhPzzhuz
         PHQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962491; x=1798567291;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vHU+Z6nqNF264PajBmLNfV4qK6pfNH1EtymvOboPDag=;
        b=V/UsWCf6+NeJaxf8q8zUxVmXZw6uxUrDTBcnVZGXfYqHu4Sq4mPDsUqAC02uR7oPGE
         q6RLQCtZTAKyBVnnU468ioRl9xWk7XK9eTnQimzyGITx1GlGQK5gsx1HYrFwbxz40FYR
         YJqPHowblShqh9ufH4cSolx5TkMzQ8NG8attEKEEiTteM3MSg9/aE3O0SyXyqqZuxyau
         bs81uGsBIGoUjTwaK3kt9dOiwJ1sa7tp/RNrIUpmBRh/puRk+hDbUleY3kG6eecF3K7J
         EkLXigoYYzs7ar0LhDPA6TVMpA5AVDwVTOkvuGE6xgvQh07PRb1D8DJN4+BJ+8BHo2I0
         W7pw==
X-Gm-Message-State: AB4q+uHZn/9PujsNbNGHf3ixbIksWt5cnGWM1E1BQ5W04Tdl6YtuLAUG
	84wpD6YrAkrWZR7hFW6xRBcIJqjqBJCunaKfVpd3kmuNiuH0l/RUWHYLcLv7xka5kIdwSdOOpBK
	zK+hcCEQ=
X-Gm-Gg: AZFdTZdOltMROpW41HH4YBj4o/qosuHClmcIGJ8mm2OTh7mfj/IOcPc4GaUneMFOv04
	A338rCId4dA3j1wZWwAzS2/5caR6PoRF/XjWfIVb/pekraofV1F82g5F+gAHOXaC2aq5wNoeD0a
	aZ1ay/FSMAV6FKzSsgxXN7Xp/7N92UEesarmKT0bw2Q/KV2KhNNq1qPwTB0DpLI/SNrsuguOSkv
	m6zNc0NqAfuC4QZ3nuJKHB/Xup6Sb50BoNkXwgwQSb4bZmdNShLqNou4HS0xPKH8Cp6osVzfovN
	/DSxOwczLm3e7QwPH1Dv+EeKNm0UBq6VcuJRMC9ssLdC0lL9LoBb8PFCqbBfUEIQEo0OE0t9CGM
	Ktq4lfckfL4MNAk33t/LqUiadXMob2DEw7kb4u0vln5jmmeAIeBsBslCrNAEMp1q4Kin8R76U/H
	1vm9T/zORtCMeJ76O3LAMYtC8mxu3ccfI2a+kXbL6wXDA6Ryfp+dfGkHhbzwy5s4LrAy8ZTuC3p
	njMPDxMrmdIboDO3UC6SXCcXQayLQlnc6ExZ2phrEGQvN6cM5AhDnNsZQSIe/ysLb/wAypwvx7K
	qsPip/Q7xUA4GjGB8v1K8RppWimIxYyl7OZ2quDwp83d8d3oj5Aeqv+WugWkR9zJvtF+LQjBR+c
	wxPhkpAhwmbWwDa4aQwckoddbwDBmRxndx4B3MqDGKh2Oi5t8dnLMhJRZEfy6VhrbDo7RbR3P9C
	NQueX9C4N7
X-Received: by 2002:a05:7300:504:b0:387:4867:8052 with SMTP id 5a478bee46e88-38b145b4ef6mr4021642eec.0.1797962490884;
        Tue, 22 Dec 2026 10:01:30 -0800 (PST)
Received: from [10.61.97.38] ([155.98.132.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a363e7csm35050086eec.17.2026.12.22.10.01.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 10:01:28 -0800 (PST)
Message-ID: <9acbf5bb-520d-49e0-878d-010e4a5ced16@kernel.dk>
Date: Tue, 22 Dec 2026 11:01:27 -0700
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
Subject: Re: [GIT PULL] io_uring updates for 7.5
To: Pavel Begunkov <asml.silence@gmail.com>, torvalds@linux-foundation.org
Cc: io-uring@vger.kernel.org
References: <b0cb0386-6583-416f-be1b-48bf870cdece@kernel.dk>
 <f5ad8e7e-d0e4-40b4-8641-89937bb49fca@gmail.com>
 <59a42eeb-bfc8-4650-be01-ae4fbdc7c286@kernel.dk>
 <e4a8b271-22aa-44fb-bee9-91142847a214@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <e4a8b271-22aa-44fb-bee9-91142847a214@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/22/26 9:04 AM, Pavel Begunkov wrote:
> On 12/22/26 03:58, Jens Axboe wrote:
>> On 12/21/26 3:00 PM, Pavel Begunkov wrote:
>>> On 12/21/26 20:41, Jens Axboe wrote:
> ...
>>>> - zcrx fixes: reclaim returned fallback buffers before failing with
>>>>     -ENOMEM, and check the DMA address alignment of large rx buffers.
>>>
>>> I don't know what went wrong here, but this pull request contains at
>>> least two commits that were not signed by the designated "maintainer",
>>> change user visible behaviour and/or user api, and were explicitly
>>> flagged as something that should be improved first. It's also
>>> concerning that a fixes tag for one of the mentioned patches was
>>> altered to nonsense, which tells me that it wasn't given proper
>>> consideration. I believe it's not the right approach to hastily change
>>> uapi, which right after will need to be worked around.
>>
>> It's not hastily, but when it's production issues and a vetted fix, then
>> it goes in. We can't keep waiting weeks on responses and fixes. If you
> 
> There are many production issues, not all of them require a kernel
> change. What concerns me is changing user exposed behaviour without
> properly assessing what the issue actually is and whether there is
> already a solution. The zcrx patch in question is not a fix. It's an
> attempt to improve performance for a use case the interface has never
> been created for ("zero copy" is in the name), while there is already
> a way to deal with it. Merging changes bypassig the maintainer that
> will tie hands for optimisations for the main path is what I object.

Then be a bit more responsive in dealing with some of these, if I don't
pick them they often just get lost on the floor seemingly. Like I said
in my original reply, just send a patch against the current tree with
reasoning. It's merge window time, wanted to ensure it wasn't lost.

-- 
Jens Axboe
