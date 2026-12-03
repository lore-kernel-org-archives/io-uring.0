Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299822;
	b=X45TLu6o+Kqj+XH4GR0/iPCIbXkuOP+R0gi7nIpMNB6+gOrtJX6cQRfT6GA00UGRIqBn
	 KPy4BBSyUZBnqrG7+/ivPxoIE+/5ILUlzQX0TYxgpB0fyQT78DaGi89q6t6L1QhzyG9UI
	 SrEtyC7uT9bxuNR1H+fnPZZJuc6s89eQ0QIEDhu/8Pw+6eFAfZ56OcFcCqGmtDzuEe7uG
	 k6boQd5zXYuJGcE5Znxflhh0bCj2bvsIsYQx1pkbmKbzAN4Q1ZIkTCK/n3FN3VlDWQICx
	 qPtEm/I5y37Z8u0widYApp/EFAj8uCC9dd9XP+y5ggdAavcpa3fuhqnZXdNVPA8TowA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=cepxpcSTNMHpca5qzxe5bKfTYvgsYkjLCog1H+JoOc8=;
	b=gmQyT0Hib5wJrGLlG1a9WB9hWYKEHJ7+NrXfxWFvHiZ74Qxwmn2VAnHg8DqRkxhx+mVw
	 SeKxhZ/5AMyIz/6zCbibTsDRWEM3aKXxLMHi5xDD4fvxCPw6UYeHtqbomqx5fHiB2pOOZ
	 kSJ3KI50XTmIXNpgq9BOKlNOiI67/XVTVkOza20phlY1djaXOexrkm9dusDkMq9W7IcQn
	 bh1M44GI7y35GPDzymF55jzV79MfQVWOTVaHz3yNnHm8ebufEPBF+m37tyjnzSsruD9NT
	 bblNgCsI+j+MwZ2cJa+VswIiMtaoFM+BOQyJ9rwiaLOe/+3C4r3J8MwbJ0NrL5Viy7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="jsI/bttV";
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BEE2606CE0E
	for <io-uring@vger.kernel.org>; Thu,  3 Dec 2026 12:10:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BEE2606CE0E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jsI/bttV
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so10838753f8f.0
        for <io-uring@vger.kernel.org>; Thu, 03 Dec 2026 04:10:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796299820; x=1796904620; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cepxpcSTNMHpca5qzxe5bKfTYvgsYkjLCog1H+JoOc8=;
        b=jsI/bttV6yinVJfcTMmvR5bejTcR+3SQniiVbteDDuwpp7Ks4ovGa5nQV+scI8sOc5
         Ohj8ua8xmtwN/jEytKUeictSXnk2aw7Kt1iYRj+3O3tc05f5hkU60bbx1Z1yQOreb5zn
         ur0ZGUEmqLxL9onUxi+d8Fet68WaV7Q7YQ7bdylJGmiaJiH4AmUXCujQ6Zxx9KUkraFt
         Dxz+HEuLqErnZl5MFoMSpyJxkOw1xCzaa0MkdSPifBjSbLLKkvxZqtrLmTysCYY6JwZ0
         im/s0HS+RB/g55k9eXEKOgNMbTNHrk5nCYumW+AN+0yEsDXvMkd7/yCtbuNDROJWrMh5
         qoTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299820; x=1796904620;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cepxpcSTNMHpca5qzxe5bKfTYvgsYkjLCog1H+JoOc8=;
        b=rFLhPGe/OEK6MX1933iDeGuk3LZaYUjpRKSanbBSEgjm2RL/PZI7xkV5UYcXpoz3Vh
         31+XO/P4NLyT8uLiSFmWvO6ak4KlgFd3tgAaCescfQVCM5fU/1XxXOtQ6wNu6yT0UaSi
         2rAwzdTD5kuqy8rx31XC7E+CAFy8SohMGfpSYJD4RPRihpynLlnYtlRImj2WYKUNq89S
         e0cLze0cXnhye2iew5ZN3Pd5rw7P/Bf+I23RS0CbeAjq3dE/xtHUIZtE/HCQnfQHfuYw
         MyZrjxtzW5ROrmw8P+IGZk7HQ+XwrUTcEb8DiebnLRiwcZrg2zp+Z2pIVIKN7W506OLY
         8hbw==
X-Gm-Message-State: APuU4Z+KW4H1IGP9mPadb3V2WuEb03R0r/py/Y7n7ey9qQ2JcRCzGKMP
	j7I+N61AdIgma+DItEfqmNut4n8S5etcNa0NMIdGYKx8MPj3udi6aJ8X
X-Gm-Gg: AZFdTZfKYL+wGgUesyzBdV0B/OUA/AJepTnt8aEl5/5T/q4mCZp/DR/KR09bSCA03IE
	EwA7ssp8yZdknqGN4wiqjcBMWSkvH05pKTBCUzfrkRuudg97U3U5wYhZW33458UBmFfFgpEXDQp
	HYE8pIVJNQkgyRWHXMTji+AgVpjSLCSrfeO9MEFpBClPRN9h1v/9kXtxa70rutNzb8Awlgym2dY
	C0JPzyZlr9xtCzMaoM/ppFNOGjPmfWyG68yk/fbw1SWBhRWhz7+sWPr2GVcTOWrGduMKByON3Tr
	1xEn3A6theZmi/47sClfXJ3Haz+iIhyiDOTDy07zxrw3iJOBACqv2mPjOEmK9dLsurJv7ja553t
	fSQEZHO4iepd9VvkLqiuhqmoXTZJvSUBLbG7anI5OFOA4rBxEnQz+tdTLyfxNlV88rQuINqSFLv
	KJr8Q9f+5l49IjZcHUbMFP/xKOiHPHVvUkchrqAcTzOgFwTLHeY84fxKhrHOmvu5Bp6cDKYIOH5
	83a35jiwYvtYp5U4FKwuySTUNCxktFmpKKfrq3d3U4GI/iSyrATM7drFwozcBhl9Ty7KDVCH9fp
	lHrclUcrqae64nKYGeHyp5+1/s9POwkRgwAuST3DBGBCt5AcsMcv7+m6KM8O8dKaLouAPSb+jd1
	U/kb5hCWUX0TEXIz0IRFQsY9n7mTi2ekFWBzvOLzZ+oNtdUvJxlheJWhSnhKywdz+aYxoTc8XpT
	l3OJoYQx/uhoE+P2VaK3P65lY=
X-Received: by 2002:a05:6000:1846:b0:4af:e519:ccce with SMTP id ffacd0b85a97d-4afe519cec9mr89000508f8f.6.1796299820460;
        Thu, 03 Dec 2026 04:10:20 -0800 (PST)
Received: from ?IPV6:2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c? ([2a01:4b00:bd21:4f00:7cc6:d3ca:494:116c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ad644140b5sm80094640f8f.17.2026.12.03.04.10.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:10:19 -0800 (PST)
Message-ID: <fe5fc41e-60e0-4d3c-96c7-ff01151123ad@gmail.com>
Date: Thu, 3 Dec 2026 12:10:17 +0000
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
Subject: Re: [PATCH 1/2] io_uring/dma-buf: release the I/O context before the
 target file
To: Diangang Li <diangangli@gmail.com>, axboe@kernel.dk
Cc: io-uring@vger.kernel.org, linux-kernel@vger.kernel.org,
 Diangang Li <lidiangang@bytedance.com>
References: <20261130072837.4191677-1-diangangli@gmail.com>
Content-Language: en-US
From: Pavel Begunkov <asml.silence@gmail.com>
In-Reply-To: <20261130072837.4191677-1-diangangli@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/30/26 07:28, Diangang Li wrote:
> From: Diangang Li <lidiangang@bytedance.com>
> 
> io_release_dmabuf() drops the target file before destroying the I/O
> context. If the final file release runs via delayed_fput_work, it can
> drop the importer's module reference before the ->unmap() and ->release()
> callbacks have completed.

Looks good. There is a discussion for 2/2, but I'd merge this
one first.

Reviewed-by: Pavel Begunkov <asml.silence@gmail.com>

> Release the context first so the target file pins the module throughout
> teardown.
> 
> Fixes: 62e4bf5b25d4 ("io_uring/rsrc: add dmabuf backed registered buffers")
> Assisted-by: LLM
> Signed-off-by: Diangang Li <lidiangang@bytedance.com>
> ---
>   io_uring/dma-buf.c | 3 ++-
>   1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/io_uring/dma-buf.c b/io_uring/dma-buf.c
> index 61825d59e384..255767cdb1ca 100644
> --- a/io_uring/dma-buf.c
> +++ b/io_uring/dma-buf.c
> @@ -4,8 +4,9 @@ static inline void io_release_dmabuf(void *priv)
>   {
>   	struct io_buf_dma *bd = priv;
>   
> -	fput(bd->target_file);
> +	/* the open target file keeps the importer's module loaded */
>   	dma_buf_io_ctx_release(bd->ctx);
> +	fput(bd->target_file);
>   	kfree(bd);
>   }
>   

-- 
Pavel Begunkov

