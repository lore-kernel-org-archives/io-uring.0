Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796467747;
	b=lkibAsjwbgSB318eyeagLP2dsI0bbxmZGQXg6nnSRbblvwx0B5Gnc6cGDvOIRy/Oww2E
	 664U9KfCxnflNCiTH89q7Jko6yEdv5eu0LNW+bB0SFxZDpzzUCtxOIcBxuZ7sFG9fkoeU
	 g1STQnQiwedYOZlkuLnBq3V8GsANzhAZCp75e9XLyDEV/nlpf8IRN+/nwfq+c3o37W5+V
	 ISiGjrNkHChsZb6cOF+U+FHBOqLyNdNnmLJU70zKV0z9b4+RpbIYmvpSgnQfOU4rPEpJq
	 A9SHTynuc9JInMA9908tbS/aV3sH7O6RllzGcfsHaOhec3vQINHn/vXh1y3D9J5htDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796467747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/Q8MCCH9X/Vz+e9pi7yIIRGt3yEdh4YV2k7Y/eHT3iM=;
	b=gqUK81L/q13ud00CfKgT3bEhCXFpZiaQjwriLNqdSee2ku6ZWw8SLO+O2QcUeyrHz2mw
	 CX04SVsRLVX0pMbhdXOPT8/dKvRaA8//0vuvsfR3ryyzLtwhBkTHtskOMPyEI4NKim5Na
	 JgUSeOBy6B+9XyrQBbw9thKj6YHiLs1fOLIjvboVtlXJCXi4oFzc8M3KqfsQ2/udcDC3K
	 Ud2G7uJkyGMgR4AwAEEClQ+UFv+Fr3Z4rYXtWaWecE/eromXdie+g1XYhgfuZlK+eqxJl
	 NiIulhseMaMT+k8I6fxSJfJYCzhcAQZR7mNQCQ+nuOZ6waozkf/q1Lvr0LOoyqoJTYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P4cXvRra;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA625606A33D
	for <io-uring@vger.kernel.org>; Sat,  5 Dec 2026 10:49:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA625606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P4cXvRra
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-3874cf36e63so2525527eec.0
        for <io-uring@vger.kernel.org>; Sat, 05 Dec 2026 02:49:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796467746; x=1797072546; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Q8MCCH9X/Vz+e9pi7yIIRGt3yEdh4YV2k7Y/eHT3iM=;
        b=P4cXvRra9hmhtiGqbZZCNiRQ6kSX/eFXYYGq2vVglhBN3zb0s91M0J9JNSQBXvsDLI
         xjh6P0Imf42dx800a29+hZg3GWZSPyWlEYEocFdzQZ21WkuoK0IjtTf9Mq5mnPs5B+3f
         yExZNSADs3wj+nD1HNaKoEbtQtAQ4VR9uMndzG93SDWU1FjfV/QJjtTBGK/qEvo70BwZ
         qFi7H2OaWIR0grgL995HDR6IYOPjY+NY3vEcdT9JVjxUgQzQqj+UxPZL9ySOBci3cKQJ
         FKa+RqKf6/vEsWVnS1vM8l6QBarbp13hShhcyEhbblogamciYCV5aJtL3dSX3qxWlLn/
         bXjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796467746; x=1797072546;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/Q8MCCH9X/Vz+e9pi7yIIRGt3yEdh4YV2k7Y/eHT3iM=;
        b=caR0Bej0kBGnTiFNeP/fawZ8Q7I74lfGriXFr1UAscDXJNJuXekcV1LUfmDBnh87tU
         GKsqJVYcbJq4/7nUp15XapbIHrRgka6tuDAWy14DE8Zd6i2CjAnuJJgFRO4mP6KxNSxV
         P+0fJjVqOniE8u9xiozaQCl8BBMHMYmfxMQuk/iC35KoLvTErwqfDwAzjShVQniaST2V
         +VQy6c8BMjEKu1kAM95cY5rvKL+vZOZw/+YxjawTSfS8AWcy7yzcaM5F52ADhUc9KJWV
         Y3KSNCT9CIKrSIxhwCqIacy7bBixCHFrr+Uw63M/o7zvvTAbXsmi5cbpPAYbBdcsjF1W
         nQAQ==
X-Forwarded-Encrypted: i=1; AL+hErGqr5o5oMi8Ovqe51vZKgcQtOnCpkznFFb5+GsjEloQqUSIOxD5NiGbmuLon+0O+k+IjGVJ+sr/qw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFJ4aKxKo/bglyxK8g9yoaQv+HADSQQ6vK1kx8VBVSnYtnERG/m
	MPWV6AovGxD3V9Fjjj5ynMF3rWdft7r72q8a4ByPJA97efjvxawQnj2jBHs67HN0w1/RRA==
X-Gm-Gg: AZFdTZd1bCPztyvh2BKYTSuwcC8L3BQgn0Bjdxm/LSvNh4vS0WrmRYTjZj3k0j0TLLs
	tm0Flbd7P94y+iynVmsBF366qZ4MPm71Y8eQpiw2nN+pp5sKDlON4gCMauD+EU36yV+ai5VOUp2
	QBovlkPXRaMWczd+MvlJMnGDcxRQGyZf52OzWKXbtOjV9T8sBan1CXm+1svTkoT/35Dw8we0QAd
	Vl0IcfKZqmGuHJpWbXlDKPRB+pL7/i06MMSTJ8+4n0eZPrZAsE60S6N6SRl+t1ZHv9AJyFzHslY
	jhWgecF11YMLX19hrtL7lvWVfqRFiCVPxKoKLK+F1zCVo4MtX+OkyLiclxa3i6F84OcjqfU4SbJ
	AYln/ZZcaYUoNjGpyCfmbXB4tmN5JC8qezbrJDgcuoX3HWO63iqyv9r9nNFRJcsNJg9Sgd685cF
	+y3rOKjYtyPykl+PfcfLAlUhW5wpfgWB2Wo/zuo8CBCUx7w2RqP60L8SObyGy7aAVlOQv8B7kx2
	igYDdd8mh5Ns4TlpNDku7hCzw6kcb8HY0ySCn/upSEFUgCqLDsioYP6Z9nCBDyAqArUiAoNttuJ
	nawyd9Shl7RQssd5qOF+qgCxteSKePO1G1ggZqkc8lnc04zwbz+sx9Wl+D9YE5GFNg==
X-Received: by 2002:a05:7301:da01:b0:36e:800a:71fe with SMTP id 5a478bee46e88-38751fe5000mr4662141eec.1.1796467745867;
        Sat, 05 Dec 2026 02:49:05 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd32sm16908941eec.9.2026.12.05.02.49.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 02:49:05 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Pavel Begunkov <asml.silence@gmail.com>,
	Keith Busch <kbusch@kernel.org>,
	Nicholas Carlini <nicholas@carlini.com>,
	io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/2] io_uring/fdinfo: don't skip the SQE after a 128-byte one
Date: Sat,  5 Dec 2026 10:48:54 +0000
Message-ID: <20261205104854.1207958-3-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205104854.1207958-1-hang.zhengyang1010@gmail.com>
References: <20261205104854.1207958-1-hang.zhengyang1010@gmail.com>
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

For a 128-byte SQE on an IORING_SETUP_SQE_MIXED ring, the SQ dump in
fdinfo increments both i and sq_head, so it moves on three slots instead
of two. It then skips the next SQE, and the dump goes past the SQ tail.

The i++ was added to stop the dump at the tail, but the sq_head++ that
skipped the second half was kept. Drop it.

Fixes: 101e596e7404 ("io_uring/fdinfo: cap SQ iteration at max SQ entries")
Fixes: b59efde9e6c1 ("io_uring/fdinfo: fix SQE_MIXED SQE displaying")
Cc: stable@vger.kernel.org # v7.0+
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---
 io_uring/fdinfo.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/io_uring/fdinfo.c b/io_uring/fdinfo.c
index 46e64b041360..bd7f80474144 100644
--- a/io_uring/fdinfo.c
+++ b/io_uring/fdinfo.c
@@ -125,7 +125,6 @@ static void __io_uring_show_fdinfo(struct io_ring_ctx *ctx, struct seq_file *m)
 					sq_idx);
 				break;
 			}
-			sq_head++;
 			i++;
 			sqe128 = true;
 		}
-- 
2.53.0

