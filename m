Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797387079;
	b=s7v2rvIAPhyrcZrckaDN/dD3Rp50Dur3RJKAsAP75uqjBEEKV7fgjbgufA7TEM5/nOkB
	 vRLTqUKzCdz8Mb92DcmC9/AXHxyJwPzcayGe/9Hj77hlKyOrapwKUNLMlUMsWjWEM9CJV
	 UUB/QMERbhgi8jMrOXAdXFOjTdReDCcheWxx7sax+aaZFDjiHh3oGQN4MGaCgFv14Hb8/
	 tgtgEUmdFdoO1ga5QYgbUb9z5ntjoZpMpK5umazHmeD54/NT75Sl6ZuFkK2kii6p3+19R
	 Xwn/R+hyMdVwH3q65TbEdnSPcb2fXUR0VaBaDZ/cVrWdfD/euFGWBJ326kO3QK4+OIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387079;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer;
	bh=l1SWtmF2T199SKJJh+Wr4Agx/cGqKi8xoHsku9DSWTo=;
	b=nPkbebEMLJjlsfZcwQfIVuuwAGmp75y/UTR7yk7B2cGLU5JxuMxIrO5QlSrp03Dm4RN7
	 aUzrCt85DnS8tJrZc9S6vCKLehD8xWJ3otq3yU5yBiBkM4aKIDuQ/+S+IZK2Jeu3tN0th
	 lJmCz/9Hcr7FQECNcmtPKYEB6p7J2BsVvk2g268s/t6SrmWbZN2m4kkKyfdiLA+3soC98
	 vYL884IuebtrErqXijKjx8cisT9+3PH3qcRb2XiT8fZ4qoDqZVMU6fixvDkG3HQ2MxUEG
	 3iL4XxF+a4+QPyHgivvxaiah7kY3FYVDckFGhW3HBZbIXwexINTL2tksAvSaEBzLbig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=KirMXxGa;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DE87606A31F
	for <io-uring@vger.kernel.org>; Wed, 16 Dec 2026 02:11:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DE87606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=KirMXxGa
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso841435a12.0
        for <io-uring@vger.kernel.org>; Tue, 15 Dec 2026 18:11:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797387073; x=1797991873; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l1SWtmF2T199SKJJh+Wr4Agx/cGqKi8xoHsku9DSWTo=;
        b=KirMXxGa2omIIgKAS610at0x2uU522UpCquGC+c6fiP7MIPxzkwipIXDV2LP0DwRwe
         Y+ekEr5vRmamXLNyx7jIlSx21vbXhXIHZy5Wy9VVWfK9RlahVJngcOqiP5fufDbtz1BF
         3l2WZ0nY2MKamrjB6Scfsn0E9C5cJr6Tfil3YGzYaX3+YVI6F7e4N/NDIi7vgUypSnn2
         UiT9N2qER+SCa/oR9RANGHsb2B2Ut24YHldVTCJXUBJj/GWaqxkPBLn3RdTBGNCs4t+O
         yDVbGj9IcZO8msIsV+RKfR4a+sEDX9KoKGqT6UnwOlHfHiBCqR6TfQ8UaqD29IfU5bUm
         K7ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797387073; x=1797991873;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l1SWtmF2T199SKJJh+Wr4Agx/cGqKi8xoHsku9DSWTo=;
        b=u9gBExQFKIeWjqYb3rriV/8mVRDJG4alF9qWipAJbYCHEx5Vk5x0KXnQGXXCPxeOuC
         jxWVcFIvjpAaKNDsoYlnpp2zFPCWClWlHGsfsVLCPndHv2g//ghFHSpr4UoDA/9vfVw1
         gYBIlP4KIUfJWKvyi6tAQ3u8QFb7orZCicA9rKVicyfLFA5hdZEkrPCpHtXCvZ5dItzE
         kRQaJvOyojbLtHFVIY6momZ2j3ivVSvh86pp1TNtaOV/tlYDgCevAzSAjYkTgkHDTyl6
         GyI4vhOVDIokDjRc+bMubuEMTuJgoPzHHN65aW8F51FF5NnE62O9Sf/ZYklcp5eFBQ3M
         XlJA==
X-Gm-Message-State: AB4q+uGalAInJSUuJN63e0VfKE/YCZWcnmaqRT7qoroiJEe2JeOWZgXa
	MfYS+tXqR130cg0pr84pe5XZOqNXkFGHXmq/VrSbaTHzBRxBVMTmLABrTQ/SbE9MPyE=
X-Gm-Gg: AZFdTZdTftxNy03EX57gcNjLv+xGn64Yd7lBrq8RoWF60Ohq7iogpFdmq47SS3zWV5s
	kOYgRh0YcxQEkLFg8gT6mSl07rNuTvH1bfWAiuoyAgbSx4jeDyzECqeTtqIo/bc7KPxipGsHWop
	3zzO8xUn6BRGSz+caWglA8jvDlT6d4nr4lrImzSRBx0mvtSMvEuVmKr3PrNwGcsWkMJ1bZ/5W9y
	B6LkMiN9zUL8lR9nFV8xKKBMNJHw+uP2al2eu96K97wzYHC73HW1AlCTL4sO4jJCuYS8gkZ6rID
	lboyQfQvxI4H3MX31769bewiWUk0iG+yCE1bsHMJHU0+m7zgihkqXFxdJVEe3tFOqd1ejXFuaJT
	dEasg+ncCRqbOsBNdhex3KXC3Rb5AGDpIKoOyoU+tRCGQlRhso6bvvb2o8k5Znan1OV56OD3EfI
	bmgSBg5nPy5r5zTLB7esC8oWm5vONiKcw5emIn8oMGC0ZbfFAqgko4s/o+deKOVbP/GQjrdz66E
	BuzL9SG/aXljmNDupk8Dh2P4okhjyJawpkg74i0vNL02z8l24V7IMWws1FkYV5ery47FtqHQwBZ
	9AzzKMXAcqWvlGazB32M0PV/4Jg4+CDJyJtC5iphRzSGPKgYR5amuRTxZ8wn5ekP3OzdtiGQj4f
	Oiwt89xUE1imVKf6eKtp/ihrKKFfLQ0mcMnmzEM6EqmmyYkYVsmVJ8K/aIT7+J048fM1Mnw==
X-Received: by 2002:a17:90b:2709:b0:3b8:23d1:bb48 with SMTP id 98e67ed59e1d1-3b94ca1508amr450658a91.49.1797387072553;
        Tue, 15 Dec 2026 18:11:12 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934e34e1asm6889913a91.2.2026.12.15.18.11.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:11:11 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: io-uring@vger.kernel.org, Henrik Ma Johansson <dahankzter@gmail.com>
Cc: Christian Brauner <brauner@kernel.org>, linux-fsdevel@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261216-cfr-rfc-v4-1-1e603baadf6d@gmail.com>
References: <20261216-cfr-rfc-v4-1-1e603baadf6d@gmail.com>
Subject: Re: [PATCH v4] io_uring: add support for copy_file_range
Message-Id: <179738707153.229277.16793728288773354883.b4-ty@b4>
Date: Tue, 15 Dec 2026 19:11:11 -0700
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

On Wed, 16 Dec 2026 01:06:22 +0100, Henrik Ma Johansson wrote:
> copy_file_range(2) lets the filesystem decide how to copy: XFS, Btrfs and
> OCFS2 share extents instead of copying data (reflink), and NFS, CIFS and
> Ceph can have the server copy without data crossing the network. Neither
> is reachable through io_uring today. IORING_OP_SPLICE requires one end to
> be a pipe, so the only io_uring alternative is two linked splices through
> a pipe, which always copies bytes.
> 
> [...]

Applied to for-7.5/io_uring, thanks!

[1/1] io_uring: add support for copy_file_range
      commit: e2497e33c45ad8ab8368a92b8160f68f8b18b730

Best regards,
-- 
Jens Axboe



