Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422841;
	b=DjoGTsFiEO/UQLRKosmjNz74eYWlNpRe6D29NsIUje59V7ZwLRtUfsPV134p79zgVkFC
	 MkGCgkP41LYPeUlBZNjC7vzJqq5C4TrYqJVHuYrbuNHHdhEf8BBIHn6VOVPpsxjuweLRe
	 idLbhoL9+nLmJbf/t3GqJMU6TMCuKOf5T00fsuBBqHxmUQ7w/3eTwkANpXPrWwcabXt6S
	 pgdkcmd3I8vcnAnZcsD00H2mllVyQChat3LpDzQZRskVd3BW5NneXZEWQzup0xKpQmPeU
	 ok7rZOJqsR9/+5aMo8VQ68lDbY48LDV2RZXGrDAeRlRA3nuCzREiXomfPbG0M/FyAGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=swNmrQI43VgwRR3nWupxi/o0pM3/qaVUh1F6N3jepFw=;
	b=AreEfccvKe11/0hajldKXoq3ods10/ZTA+/gmspAbHL0km2obhQC/sDGoqSxGiMiNogC
	 An0OSvLxCSI/lwYOIqVkpGwR8CWF6dNNdDaQeGpAuQRiwt2HMN1ZyayrE5zgBnbf1e317
	 D7hq5WoEzwoin3I/+Mb2OvsXTRgTxYOi679h+To7JIQn7gjUokX+atVLPu8jJM0Equ3Qt
	 rgcxxsK4kqcCeBF0qJn6Xxl9QwhyJH1Bt5PTlXreQy/vTs/FxpCrLELXslro7q3Xf4Drv
	 Ubq8rzlPrjgPIDUEpZmt0SLvJ1c/Hgnl2VRpe6G95Q2AfqSixf4Vaj3jN20k7We47BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gOkffRhY;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B249F606A31D
	for <io-uring@vger.kernel.org>; Wed, 16 Dec 2026 12:07:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B249F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gOkffRhY
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-49d05d51553so13915015e9.2
        for <io-uring@vger.kernel.org>; Wed, 16 Dec 2026 04:07:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797422839; x=1798027639; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=swNmrQI43VgwRR3nWupxi/o0pM3/qaVUh1F6N3jepFw=;
        b=gOkffRhY4tbVsepyE/ORYvg2xuvd4qB6PcRI9tOEp0NVGOe+LCeFbdlDp7I9/VMBCf
         kjr2Si1Jlwl66CtSnFjtA4MyMihoN24vD6x7pAAkQFYVLFh8TozZ/A8QjFYqw7fNWcwZ
         x97lSqAGsRvkbuUlC90zyCQ+YRuh+kfUBFXlfJjmM7mxO0EkIZqCKobBQ7RzQym/UIau
         K+pHDglQKFlK1w4hDw7VfNx+pnO7aVulS+U7Liy+Vaa3RNlINqhqoCUDEnGdiKj0HNVQ
         E9kk53U7iF1bJfqcF1zAD9tnlX7TvqYoUOSZIYjlhIfuMt8bJyCQE9coe9tIBMUm8rTb
         LowA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797422839; x=1798027639;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=swNmrQI43VgwRR3nWupxi/o0pM3/qaVUh1F6N3jepFw=;
        b=mjwUly1R7WGMMfzm/61L9vIYpaRu3CzHZ3lsPE9nR1IYdg2wN2z4LeiXLNrxpyThmq
         miFLmbYSvApFlz6ctufh2pDpI/cMOvpZX4i/+Jepk5UHwRubq0NolBOQrpRhjTRpSpFG
         +m7x7G2Jo2HHEWSo0Hmq/AiIv6laqMfIMhFXrYgROlNpQ7XoAZS1+j9gqTYuUyWO810H
         szraMLq5MiyspNkE9/86+iVCHmd84UPbwmyi0jisD5DUrPf8hwoBVRWVv7WluEsGeXmo
         c/HWQAlyebdTMswZbR1nIHn9mgiFB5OOa9Eo+W4MskLkqPcaQV6IUBxjj61lkEfwqSRG
         HZsw==
X-Forwarded-Encrypted: i=1; AL+hErFWF/o7p5ypIOi2wPrj8YlfetYzjcdfIw50EfjlQ0B7aExewrUN4bCGWMEjQvPJCtqFCzyWNboHrQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHHiyBfn2jvlpztUFtNoUtb7klED5XRYiH84Oi7lbiXcjxJisun
	l4zOCRwy+zTHMMvd/M3FbgbpF22j7KUmaOP1CGnXeDAbTQyHQpkRK0oo
X-Gm-Gg: AZFdTZfjaY8L8BikvglVa7bxTldzyX8Ip11xCV1jHX46HUThVEvqMxDtMbq7YyI9RFb
	RFnZUJgvk5JoiHLNZGLIrhj5yacoBuX2fh7IG9YHhQg2Rko/Bfi0kGtevVh7+3O+8qr6ZV0mnjW
	JRZUBN2QzsfneP3SDzAJfYXXrnwkt4P6OCL+yTawJfV8OqzgWIOnoUNBODF3WdzB5k11C0Rf6+M
	8ho3utTDVO8aRroFYUd/5A5qNBKzVKuFTZ/nQT4KbrTv49GeMEXK4XtexYePyZPCu1SZ4EJFPNq
	Zxu2qeBQ2Bhk0nHg99oBSQ4tbTt4zz/NPAM9rnSWCxUZQVDp0y/9Zxe5Ew1ha3JZ7O/g4/QECNa
	yXgkONLGJcBsyPN/nvkmRXfkyG8JU2dSmD1J+gnvYCwjdvAIeUAljpIHxmL1DVQUmn7Y1yr9C3e
	22ZmuFomm1qx4a15Xttw/n1L4z6rieqHs5bzKwlQCq8wH7B03XHMjN+QMje5fqBtNAo3qi0fyFG
	j+iG/S1BmBggAzey9pJVhqdxW4ma9VS6/mpw/dIvwqPsm1Lf6o3i6+ZjGm+rkqgkBBhnp/RsFzK
	3TS04XuZ81nWGNu4DpFWdvfMwwURBLWfwe5UYT29tLEIpLjrcNRkdSCKqjLiUYg3sZmarDGTSPQ
	spUeptRQ+hoE6AdZjgFXHbHTxubGfeUZvIxeK0m2rFOsoFdgSnhmq/AL9WZm+zc80OseYyDKR5Z
	8NBYks7/5+DNvJ9ox5Ir/m4MCe
X-Received: by 2002:a05:600c:c166:b0:4bc:38f2:7019 with SMTP id 5b1f17b1804b1-4bd9368c058mr41490905e9.3.1797422838766;
        Wed, 16 Dec 2026 04:07:18 -0800 (PST)
Received: from ?IPV6:2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c? ([2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327cc2sm5020438f8f.37.2026.12.16.04.07.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:07:18 -0800 (PST)
Message-ID: <8bd2d97b-88f9-4da8-bb1a-4f4ba007d89a@gmail.com>
Date: Wed, 16 Dec 2026 12:07:07 +0000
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
Subject: Re: [PATCH 1/1] io_uring/bpf-ops: don't allow program reuse
To: Jens Axboe <axboe@kernel.dk>, io-uring@vger.kernel.org
Cc: phongforwork06@gmail.com
References: <441205d0bc4fd8ea3951ad517315fd9405b07cb5.1796993292.git.asml.silence@gmail.com>
 <ef726508-ffcf-42ce-9a1e-fa08f879a588@kernel.dk>
Content-Language: en-US
From: Pavel Begunkov <asml.silence@gmail.com>
In-Reply-To: <ef726508-ffcf-42ce-9a1e-fa08f879a588@kernel.dk>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 14:58, Jens Axboe wrote:
> On 12/11/26 5:51 AM, Pavel Begunkov wrote:
>> Attaching a struct ops to multiple rings is already explicitly rejected.
>> Tighten it up and don't allow reusing after unregistration until proper
>> sharing is implemented as it causes problems with links. I.e. closing a
>> link for an older ring unregisters the bpf-ops for a latter ring.
>>
...
> 
> This breaks installing a new map. Before you could do BPF_LINK_CREATE(),
> then later close the link or run BPF_LINK_DETATCH, then create a new
> one. That will now fail.

Which is exactly the point. Without proper sharing it's a very weird
capability to give the user apart from contrived test examples. I
don't see why you rushed it to upstream.

-- 
Pavel Begunkov

