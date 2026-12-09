Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796859681;
	b=aGW8ca4E2FNa0ieIBJBmgtfOPL5T0SO2ain3wKEEiNQoc45c1rLCynp1kxR5euvsXMTB
	 XZHYDPE9lNSabqjLNqz+vh1qzb16VGX1NSTX/OljUXlfZZePL4Jm0IaRulxsAOtXRfO5T
	 MdEyPD1X0TJYfkgu9knHAThTQRu62mEnR5QuXRjF6xHgsB/HBBc+K/Veho0NGl7T75uXq
	 cQ8qxXqGcYGxerP60XuFCdXMPVu33eQ26ouu1Fh3I090qJ544JN3QuKLwv8AtPp3/tcKk
	 w7DB2yY4w9jWJmmCgLqEGTx1cqrh+SeZT2T3wx04upFhnXSePovZ+LYalojufjgQe7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796859681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=rUGc5yc30yevL7Rxx0RLXBelyVSiDndk8uu8hJTQExY=;
	b=J5Q8OweIONdU1Oei0/8FBRT4iblG93+KyH1UPXC0NvZg50hmwYMDax7wbE2e/2k/Z9yY
	 6MLuHKshT/HQ/FLR0AIqbFs7HTG55kB3jHRV43SHClbdw4MVb8+RVIOeYIsM/luia2U8q
	 1FbGS+vVmI7ekTDufz4mb4bPnnHVTyCSuhqPgfPutC4ecjuC9X7HYmc31MuZLlpj5+/lB
	 A+zKZlv9pohaLWE2FkOMGFjgAqhjT5lVaQgl4bWnEIqw8FTn+3rLfSZHL4lylOqFNl2n9
	 dAJu1q10/FGnPp37ECmML2JugNJDyP9qH26dUu0gRstYx5gQkdXKL1HaqeQjmYzVwjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=VMd5Vtxv;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 295D3606A325
	for <io-uring@vger.kernel.org>; Wed,  9 Dec 2026 23:41:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 295D3606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=VMd5Vtxv
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so110276c88.1
        for <io-uring@vger.kernel.org>; Wed, 09 Dec 2026 15:41:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796859680; x=1797464480; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rUGc5yc30yevL7Rxx0RLXBelyVSiDndk8uu8hJTQExY=;
        b=VMd5VtxvY7Iu0P8+RDn1ry4v4edflMUJpjuuxedoIEhcwawjpPZmLbqeEmdtYbQKZq
         6xiJZiU9W18lD3KED1FpHK/gPvIgeYRFsSOUBh0RiL63axHP6s87a91V1k2VJb2nnXjT
         2Q1PIKSZMvv563Jkdbd3P6ULGbHLHsLVSoofwjTqTflmHhGR4GZsTfkauFYVOVBcET8L
         VwuI+GXV5V9+Tt7FYXqvqzZNZWS75MND2B9bEjrMnE7kdFGGb+ZyHTaFxVXvV3pocAsa
         vu6XZJ8C/XhzlNUWVQ9chIHOrvp83Si9OyoN2msgSf/LSSh1d5PmX6W2z93owCRW01g6
         Djlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796859680; x=1797464480;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rUGc5yc30yevL7Rxx0RLXBelyVSiDndk8uu8hJTQExY=;
        b=lCOXJdVDXF8Xvg5vSC2fssRm8CqUnpIFpadTxGbYF7lvf800EalaGE883Tdqcvm0+T
         +SEL4sc4WExFLLusXweE9qSxXlVyyHIw4kuZ7EecVqn3b/LsF6ZuwpkGffgzManfP2jf
         M4Irn6QuoN8+vF6BQEUA5crm6SDNIf0/70Z0b/TdTBbwaJGJJafe7bwYZtfxtTtEJR6D
         lliyO/W/WYIviN2e7H7QS3Aksx38LfdtvDozVQfPT+ztyZw79/7ALkb2/qcyEVaVfaQX
         6QL2LYocLeOQ3VMEUgKIANr6UHdWWfsHJkZ3WAYu0wer5y/Y6QwkYqhPvseI2yr7v2dA
         mEJA==
X-Gm-Message-State: AB4q+uG+z+3rFU1K/N4gC23c7N+WrMg6TteXDE/Rgt0zIfljbKSXHlFy
	hbNrMkCZfus+8Wm/g4p086sLB/pykuob5QjKENlUNlXgFZRZsX6IXLqibU2tWR4P1+w=
X-Gm-Gg: AZFdTZcbIAcrf6dGI+tzd8yzyFkhZ8q/itw4909JRlP18ywkebhZRrxZGj46YQbqhLA
	rDlHydcKx4RwzXz10VWYziwsJ8f0+xfgGsDZTKNpkyWPcHNRQljwnlqJh+i9MVHPwqMpwtJxojy
	AjYyTMfRASgBb31PfvCiskPBxIshwPpy6guPjo5Gl3yUUwBelTkSEzuKnEHIlC81Ami63mSFDIq
	/0VW2Sk+nfKY62jUT1ilKEtiEL19CQJJsEv0p2eirF6qprmQzKYgr2wA4iGwHAV015VWPo2CV7P
	39m5VSr0+zmC9h/4+P5nWft9pIs5D6/2tV4EoSDpt7Dr2DexhfTu2Kb4+wRdNu+z8LG8moP36/0
	d31r2PltZrhahJ50/CfgmvpZrv6k2aMsnz0Z0KZEiKJf/vLYk8qqLciDUQNaoy/IDgle8Vl60hb
	8J/VytuqEh+SzXKSf/WtIOy7RBmvnBJS2VR8aYoyWWdkC9b1hJIGqUSdas+UCMvJ3R5Di8Ybe9p
	98vzcw2dGalh2gd4KCFwO8Z+wyHJTsp2RRjnqrSE7DkXYgwFcrB/gxOQuLcse2UWOecqfvVK21T
	FFeiyPZ9xWQFIQEs7o7wnN0BYg6ncUtI2cTAbUkVhA7BB65VLJa7wqNuwEm0gCVdiqvNihi0KYj
	0CQ+6UDCX/AmnT35USl+TJzax6JOvMDbk0gfyFhcAq4HuEVjrN/G99h4oI87HIB+0MTZ+
X-Received: by 2002:a05:7300:e9d4:20b0:378:1191:43ca with SMTP id 5a478bee46e88-389bc57608fmr4346970eec.18.1796859679884;
        Wed, 09 Dec 2026 15:41:19 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc8e83sm10962075eec.26.2026.12.09.15.41.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 15:41:19 -0800 (PST)
Message-ID: <754ec879-0228-46c5-8206-3b25ba81bd22@kernel.dk>
Date: Wed, 9 Dec 2026 16:41:18 -0700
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
Subject: Re: [BUG] io_uring/bpf-ops: closing a stale BPF_F_LINK link
 unregisters a newer ring's struct_ops
To: Phong For Work <phongforwork06@gmail.com>
Cc: io-uring@vger.kernel.org, bpf@vger.kernel.org, asml.silence@gmail.com,
 ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com,
 memxor@gmail.com
References: <CAD_UzBPaRF_BDH9QPP_FoXjyXr-48Rm8cY93GHsccCAqiKN7Xw@mail.gmail.com>
 <1f87249c-dae8-4536-bbfd-8030adbeb52e@kernel.dk>
 <CAD_UzBOJ6oGRdmbMkspP7vTNaa53Tf1rxkO+9OXFyeKOPpteuA@mail.gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <CAD_UzBOJ6oGRdmbMkspP7vTNaa53Tf1rxkO+9OXFyeKOPpteuA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/9/26 4:32 PM, Phong For Work wrote:
> Hi Jens,
> 
> Thanks - tested your diff.  Applied it verbatim on top of v7.3.8 (the hunks
> applied with offsets because 7.3.8 predates the .validate change), built a
> kernel with CONFIG_IO_URING_BPF_OPS=y / CONFIG_DEBUG_INFO_BTF=y, and ran the
> reproducer (plain-text C source inline below, no binary attachment).
> 
> Before the patch (pristine 7.3.8):
> 
>   [+] L1 installed map1 on ring A (fd 200)
>   [*] link M2 while ring A busy: -1 (Device or resource busy)
>   [+] L2 installed map1 on ring B (fd 200 reused)
>   [*] link M2 while ring B busy: -1 (Device or resource busy)
>   [*] closed old link L1
>   [+] link M2 after closing L1: success (fd=8)
> 
>   ===== RESULT =====
>   VULNERABLE: closing stale link L1 ejected ring B (map1 registration
> made by L2);
>   ring B was free for map2 afterwards.
> 
> After your patch:
> 
>   [*] BTF: io_uring_bpf_ops=111141, value_type=83925 (size=128)
>   [*] layout: data_off=64 loop_step=0 ring_fd=8
>   [*] reusable ring_fd = 200
>   [+] L1 installed map1 on ring A (fd 200)
>   [*] link M2 while ring A busy: -1 (Device or resource busy)
>   [+] L2 installed map1 on ring B (fd 200 reused)
>   [*] link M2 while ring B busy: -1 (Device or resource busy)
>   [*] closed old link L1
>   [-] link M2 after closing L1: Device or resource busy
> 
>   ===== RESULT =====
>   NOT VULNERABLE: closing stale link L1 did not eject ring B;
>   link_create(M2) correctly stayed -EBUSY.
> 
> The added ops->link field does not change the struct_ops map value layout
> here (common at 0, data at 64, size 128, loop_step@0, ring_fd@8), so
> userspace BTF-based setup is unaffected.
> 
> Please feel free to add, for the final commit:
> 
> Tested-by: Tuan Phong <phongforwork06@gmail.com>

Great, thanks for testing!

> -------- reproducer: f10_bpf_link_owner.c (plain text) --------

Want to turn that into a liburing test case? If not, I can do that.

-- 
Jens Axboe
