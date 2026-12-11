Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001135;
	b=qNywa8p3McojwoDJ3+2dqCxf3Z3/PShFksK/mKP0XPSbfboooJgPGiwkCLpmTw09HwQ5
	 tESlSsN4EKAGEjDflX9+0XP5LHYOMVMqL0iAtOGbdq9WC0pr+XkOTk8rqJd4Tf+DMN3VV
	 sHOofrVCBvn7mEBMPcuxXBgoifcVggWsguED3rSvkMUxd3H3Y20ElW7HsIZGRy9pTV20Z
	 U5xzQiOo5cZpKaO+IyHq0kbk1fFvVbQcBYgi8xICCrQ9/nbmVqi34gFP/0Ux5w2QFx8Jk
	 dWbp32mP2iQiTGG5sMFLwvhIl9jIuAq6jYit720AOvF+6zv1aC+2/ws/0VmUn5hU2pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=6zBiw+iSxIYn13yDXdrvHsKW0lV/wa6XcQo4fgituIc=;
	b=hLsKjZP3t0i+iCuCLadO7/B/V3pR72tgJXxpBq9wogzGMI+HK666BGIJg8nhs8ulc8/G
	 Ko/uHoWlBgUF85bXhLURlxNmVANpimkmhJaaScBPmqc+yoE7Fsi0I4Vo1w9nAk4//GvoD
	 30G4rHOWKV743rv4rYKISTNjCS3AKUR98wBauT2EilE51q8oFObPpBZBN2nyYWlv0hpIt
	 Eqs3ByQysqPioZo2qpIpEoMrmGwa0P77ObRjL1CW2P6e2zUARhbBKQzdrKlL7QACETBK3
	 plZxjPh4Q5pPIleObWnCIdveKkHWXnEXgTuoV14gg9VFeszvyeqmErihUw9Iv/3UAsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=nwe7FJ2H;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60531606A336
	for <io-uring@vger.kernel.org>; Fri, 11 Dec 2026 14:58:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60531606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=nwe7FJ2H
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b4a93d0814so418934a91.1
        for <io-uring@vger.kernel.org>; Fri, 11 Dec 2026 06:58:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797001133; x=1797605933; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6zBiw+iSxIYn13yDXdrvHsKW0lV/wa6XcQo4fgituIc=;
        b=nwe7FJ2HYu+LtAb8MntdLAUOkkN2gzgXy+2Ax8+umzUXkqSnwyphpqaIniym975b49
         jFDTmLzi7C+1aZ3Resut6cmNrCdOGGXfv/0L9XunHXKV8kHUvDo51k4FTmOK1FNnP+7Z
         S3ohsIdswBBkZHELqnBcfpNBaugw6lWKcaY9rMIR00gD+VU09PwnCgaY8EYOo639CYfL
         CiJkm68+wbqSNFggCbrgRQ/yCYOlhSFccryKBfNxFqlsSf4HVR3HwFoOO1xvoxe/AEXM
         R6o+eBR7yy5jCp4cYfObG++qGjvuX08wdVUpo9BIsiOX8hMqgU1M2HLFlYjln24H/GTF
         hdpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797001133; x=1797605933;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6zBiw+iSxIYn13yDXdrvHsKW0lV/wa6XcQo4fgituIc=;
        b=M0NAQ22ZzBdPAxLXj0BdO8RGQ1U9XPWKuFyawEHr7yPAXJGIJwEDNSy7FOiBp4g5cz
         m9T/lbeGbJUJkKwLra4KDSz/ty3MKmltriYB7H7hfajZZgE0SkKFnUdNh5L/qlH1aOsW
         UbSopW4TJZr3h+zux1r1FTIvtSnuh92bKORmzPrE484o08WAxUK+dkdJhz5F//hQkMoi
         tXluHH3s4h7uMpmcAbIvMjXzgTs5UWxoyOOwTBGcmTQ1yz5RQX/LoUpAmWC/wMptuKRd
         Pcb1x6TPWjxfe5vBURMkTULapKzv8SazN8hU05hKXupsiblwZk1ul0HocCIsPPANrhyi
         WlHQ==
X-Forwarded-Encrypted: i=1; AL+hErGLneJs18A0PGof2E0ppZa97/8KkL7NWBS8nPft57Z3flVU0JUzedkfG1A6MpjbqzJx/zPyuavjyQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uH5Ym5QzJeWVhO9Eic9MGWdu/fU52b1c4QDq51ThtTq6poHwzgi
	vq7rMEaL7PwAGr1Ip24+BBWadxjJJ8eE0UyijF0tKD+CxAUQDftvFq23VVirgkVBHqE=
X-Gm-Gg: AZFdTZedJanbZ9J378+Pn0o6XMth5V3pdk3gLO3aoADdGwTBG1CKvXX7MsKnwXOwJzd
	Q3RKcrUsnANta5vwWT34yA/eUI61TipVbhuBx38XrACF+qYj3R451FfgQ1Dw53jNnBREPhgT+kL
	sjIjkax8MSbRoEI9uZuNWzqSQ0yngWROygFMyE3XF07/+Yyk+NPFmruB3yGxwrLf6Yn/n4ckJwb
	4Ov7SBv2DLhWYADI5+J73E1EKj1qR+PV4PO1prqi40rrxEsfIlbiZo7PR640g+KDoXeBQZlSrLU
	XOXEw9x4egkWflfNwNIgaktMBb6ztXBWFFdeA0EsurG6lTpIvyCZk8moyl2Ab9pjVk4VVKCKIiC
	F34JLV//IZmSEZqM9nF8tovIytS4/72lQ7Dz0tvPGqtt6RD3xXFRMVa7QG39XwzndgvvVk1L43H
	VqrPSiUTr/paJG6EXT7BHLvSC+sFwhSzAs0uLNXKerAAVjgER9xQAHyZVCdpL/t325ZB1j7dUsH
	S+XvCYjoT8XFLJbYFAGe9v1DDfRQEEg8/Tg02XQ/eyD9fFBM02p+aeMpFk7R/9nyII3I4pdOJlt
	Gy1hwtc6x1L+K/TyPDouEXah8p0Fq6BATGQfKJuix2VCNSuowZ2Nd7K/TuR4eP5QtMz79AbwQKG
	20n/MGRGz4blU35hHCthBW0SqsGxGe3eGBRXphlm64sh18H2s
X-Received: by 2002:a17:90a:1116:b0:3b8:cfa8:7102 with SMTP id 98e67ed59e1d1-3b8cfa87897mr648859a91.42.1797001133294;
        Fri, 11 Dec 2026 06:58:53 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf5542b7sm4132296a91.17.2026.12.11.06.58.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:58:52 -0800 (PST)
Message-ID: <ef726508-ffcf-42ce-9a1e-fa08f879a588@kernel.dk>
Date: Fri, 11 Dec 2026 07:58:52 -0700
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
To: Pavel Begunkov <asml.silence@gmail.com>, io-uring@vger.kernel.org
Cc: phongforwork06@gmail.com
References: <441205d0bc4fd8ea3951ad517315fd9405b07cb5.1796993292.git.asml.silence@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <441205d0bc4fd8ea3951ad517315fd9405b07cb5.1796993292.git.asml.silence@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/11/26 5:51 AM, Pavel Begunkov wrote:
> Attaching a struct ops to multiple rings is already explicitly rejected.
> Tighten it up and don't allow reusing after unregistration until proper
> sharing is implemented as it causes problems with links. I.e. closing a
> link for an older ring unregisters the bpf-ops for a latter ring.
> 
> Cc: stable@vger.kernel.org
> Reported-by: Tuan Phong <phongforwork06@gmail.com>
> Fixes: 98f37634b12b ("io_uring/bpf-ops: implement bpf ops registration")
> Link: https://lore.kernel.org/io-uring/2c7c4e57-a4b2-4149-9b18-b35efe906d30@gmail.com/T/#m0b48e639bcba144594021a3720b96b57acce4d14
> Signed-off-by: Pavel Begunkov <asml.silence@gmail.com>
> ---
>  io_uring/bpf-ops.c | 3 +++
>  io_uring/bpf-ops.h | 1 +
>  2 files changed, 4 insertions(+)
> 
> diff --git a/io_uring/bpf-ops.c b/io_uring/bpf-ops.c
> index 5e1f948f9cad..4d12012f92fa 100644
> --- a/io_uring/bpf-ops.c
> +++ b/io_uring/bpf-ops.c
> @@ -193,7 +193,10 @@ static int io_install_bpf(struct io_ring_ctx *ctx, struct io_uring_bpf_ops *ops)
>  		return -EBUSY;
>  	if (WARN_ON_ONCE(!ops->loop_step))
>  		return -EINVAL;
> +	if (ops->used)
> +		return -EBUSY;
>  
> +	ops->used = true;
>  	ops->priv = ctx;
>  	ctx->bpf_ops = ops;
>  	ctx->loop_step = ops->loop_step;
> diff --git a/io_uring/bpf-ops.h b/io_uring/bpf-ops.h
> index 0b6d7894915e..24fe534e2fc7 100644
> --- a/io_uring/bpf-ops.h
> +++ b/io_uring/bpf-ops.h
> @@ -14,6 +14,7 @@ struct io_uring_bpf_ops {
>  	int (*loop_step)(struct iou_ctx *, struct iou_loop_params *lp);
>  
>  	__u32 ring_fd;
> +	bool used;
>  	void *priv;
>  };
>  

This breaks installing a new map. Before you could do BPF_LINK_CREATE(),
then later close the link or run BPF_LINK_DETATCH, then create a new
one. That will now fail.

-- 
Jens Axboe
