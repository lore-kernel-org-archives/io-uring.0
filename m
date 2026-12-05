Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512409;
	b=oN8OaLvVedlqO3EySs5YHyhl/a1DbSUagi2AxINZxzPXvGTGF1Aj4k4bWfhrtPFhoHym
	 FAAS44KFHI0Pzgl7a7o18XYKzcPWKv8XeWhKqqfP3GkUtiLql5zizUqVk5ouY6SF+iowP
	 ybnKQi2BjIr46KrfGhJhtACDofBk0aTn4hJDDk5WH87OKzTH8Q4Vx9VmPSQPrVfLneI3T
	 +p8Xzw3q6SXYuEtnb205xhrY9rIamL+fCOmIf95SaVkjMmjPRmry0UdNVCnmk9MzQ4/iH
	 VQkc0lm2uYPstKTnHQOfw1YPyGBhd7NNUUNU6EDdBAdFfNhaH4KqIy9fFykV/YxV9ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0gEJVlaWrP0ZAJwgYyEcUUwWufmMAiWbvBe5hH/b8GI=;
	b=nYF7Sa68NpZWLHtRq0FUhWmLIjyCaCsQCRr7oN1FuGvJCFjmCm7MVuUmlPQqaiPS0DUS
	 K1NvJ9RtsN6uvxrH0EN9oSCT77icPr4z6O3OluEX+oCC4vDDIvHfkwH88bXpafMaIcLEX
	 FhyZ53SJqxrCPlVHDF7LUVFqVNSIpQG3kwZiVt8ISbxzaMe+rKTcZ+ZlW9nnmNbS/j15E
	 df+BPgnNAYSKjPa0m37Q0eikNSmQv88ygJH5PCMZS0iJeVBojbnTpVsczWhrWGzbzftZX
	 qV+TgB8SbR8CZVw2mNOSyY3G1fibg3n80tn+fckXveCMWGTyf0fcnVhN5uQLNSNEncQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=qaR6pUNn;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ADC4606A322
	for <io-uring@vger.kernel.org>; Sat,  5 Dec 2026 23:13:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ADC4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=qaR6pUNn
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-862b76e3c8cso901241a34.1
        for <io-uring@vger.kernel.org>; Sat, 05 Dec 2026 15:13:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512408; x=1797117208; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0gEJVlaWrP0ZAJwgYyEcUUwWufmMAiWbvBe5hH/b8GI=;
        b=qaR6pUNn6Rftd9rWqEsmNEu4FXXXA+N9Tp/cb6l36OqMvmo1akgbAFQV1z7IPw/4zy
         qNoXz1pUVE9oMFB93qYYDpKPI1MbE7MJ7OMGKSA0r25K9Oo8bSez/mpC7Hi6JfcSFhBD
         Ltymhg1OX1GYAFnvccugd48IR/Ne2QXFQcnoPTqCXhZUoNs7INE5KBTw007skvccsZ3z
         i/r4TKUGYoxi43Th3QCsNN4SFHk8YLI0piyp9nxxVNkm6m6dfWvqtINXkux18OMTu5km
         lLLUg6fbTf2CfHyeQLL1EJ3qrbco11M8MTpaJBAxZE2AAW+yBhMb9QNQ9h4HkpRO9XtD
         YtUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512408; x=1797117208;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0gEJVlaWrP0ZAJwgYyEcUUwWufmMAiWbvBe5hH/b8GI=;
        b=p36M74fNYxzkRi4lXF1phxvE4KFOIRy2AUJWcFoGaqIUADcjj/eL0AEc12FcE3f/Dh
         co2z98afJ3JhruvjGW9IwDQdCihB6dw3CuSu+Qgq08UIIO4zhDQkWb9W8cIAv7evHgRG
         +LcAo3kl/bfyNgLmX09bRaFxw8p+80vRczxGva2IoVpDNGs6KSBqIN75TFFJC5MpdPk/
         pOwzcN5z3xCGGnuAtNVxB+n80zLnF6EKMwKIhDic63lqJ1aIc+s3VLEzcxAX5xzVybqN
         TzUTTWfD8nVT5Nqn1yjWBd36ONMYDuRK5Dfbz0Wn191Ypy37No/5R/J1OeO+85h1yQy/
         EyoQ==
X-Gm-Message-State: APuU4Z/HICfZGU3G2TEaJ6ShtAQXwjluJF2ROdtj3mSZyAlD6zvcggHk
	EjyU97DLX7O9T5p/b/l4m8UnxuU9Eb6loBCtiB0zYUWTxTCtMOc+7wdTkTGw/3z2++U=
X-Gm-Gg: AZFdTZe3Mfe8+gJw6/9Ff6KYEmYZo7Qe5ASQ+wEPvVS+P8vo/+brYfWRXGwiY4/K0tL
	5yArhKM410ToICyUPN6PkWDxWYi4Al1BBuO3qxYREzK/9b1XsI6r16Cjy643d7BA97h9ho4p1E4
	wGg7mSm/EzT3CXWaz7R2n2LSKNXI8YMMaoVBmmpm9zCy2BmsJhgURsIdncnIJJLgoWZIteMULUx
	zEbbNIK5ZdgD8brD0k1VwOBZJQxIk5HIHEtIYvv7joOpdNzIDYNkvtJrhjQNKZ14WD3W0oAbZt0
	9Y5KlLDM67aS4bUnUEeRNP8eZebckmuFGrDN1VE8KHHFWfKFJ5Y6nk5rGAR8TjWBOPT2jNCp0oe
	uv2PelqpO+wA17MnRYQBkycoRetbZiY1+EZFIDNX75cXlVTObCa0ibPS0vGTUN7ekLCYbYBwZV+
	KzAdIApAw78jXDBB0oSx71V3VvhOD4+5t26If/IPpbxDgXaCeHISZ3WR29m1rkYdjftyK9UScNG
	h1I/80JDk9He9sN/X1ej+2PtsbBV+mgwCnPGfhj0LKwDUYucZCkmt7Y4W+5QvfrdufXEb76Cbe/
	nEQ0NWDHOFumpv0Ljy7Z7vFed8cl3UC4kVMPwYKA/NHXYzajLzY2mTqWSProC9zr9vEbcNYWH6m
	fPDBCwQitAuaV3AAxHNZdjxA/ss9rUtOvNkO2
X-Received: by 2002:a05:6830:6412:b0:861:5c3d:4a97 with SMTP id 46e09a7af769-863f89c36c9mr6434713a34.19.1796512408354;
        Sat, 05 Dec 2026 15:13:28 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331ff6sm6269737a34.22.2026.12.05.15.13.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:13:27 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 11/15] io_uring/bpf-ops: validate loop_step before registration
Date: Sat,  5 Dec 2026 23:13:01 +0000
Message-ID: <20261205231305.4158103-12-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205231305.4158103-1-axboe@kernel.dk>
References: <20261205231305.4158103-1-axboe@kernel.dk>
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Sechang Lim <rhkrqnwk98@gmail.com>

Commit ba0084f1402bdf2946282290a3fb0af8f3544759 upstream.

A struct_ops map with only ring_fd set leaves loop_step NULL. The
struct_ops update path skips a zero program fd, and bpf_ring_ops does
not validate the completed value. Without BPF_F_LINK, the update then
calls bpf_io_reg(), where io_install_bpf() triggers a kernel warning
before returning -EINVAL. With BPF_F_LINK, the warning occurs when the
link is created.

Validate loop_step before either registration path. Reject an incomplete
value with -EINVAL so malformed userspace input cannot trigger the
warning.

Fixes: 98f37634b12b ("io_uring/bpf-ops: implement bpf ops registration")
Signed-off-by: Sechang Lim <rhkrqnwk98@gmail.com>
Reviewed-by: Pavel Begunkov <asml.silence@gmail.com>
Link: https://patch.msgid.link/20261119115942.3613868-1-rhkrqnwk98@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/bpf-ops.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/io_uring/bpf-ops.c b/io_uring/bpf-ops.c
index 6c2a587fb1bf..dfa93144b090 100644
--- a/io_uring/bpf-ops.c
+++ b/io_uring/bpf-ops.c
@@ -157,6 +157,13 @@ static int bpf_io_check_member(const struct btf_type *t,
 	return 0;
 }
 
+static int bpf_io_validate(void *kdata)
+{
+	const struct io_uring_bpf_ops *ops = kdata;
+
+	return ops->loop_step ? 0 : -EINVAL;
+}
+
 static int bpf_io_init_member(const struct btf_type *t,
 			       const struct btf_member *member,
 			       void *kdata, const void *udata)
@@ -269,6 +276,7 @@ static struct bpf_struct_ops bpf_ring_ops = {
 	.check_member = bpf_io_check_member,
 	.init_member = bpf_io_init_member,
 	.init = bpf_io_init,
+	.validate = bpf_io_validate,
 	.cfi_stubs = &io_bpf_ops_stubs,
 	.name = "io_uring_bpf_ops",
 	.owner = THIS_MODULE,
-- 
2.55.0

