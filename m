Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798891057;
	b=Mu4mkYdkQFjirE4x3ekbczzvkNLuwrIi94xI1VnPp1N+N4P6ymcTVnUROckb10+3IhoD
	 TcXJ6z2qz5v7njMpNx5N6uWP6HG+RSmCTtBQYEfANKVk8T1BYMkBidoREzOJMzhoe/lZ7
	 Z6CgvJxaYND4zB5Gng1a84xUgVf3yJV3jFfcDa6qkF6Dh2CYks6gtL8u3zWnBINSmCrLT
	 vGM4+8jxEi6bJfwlK0ZaqftNe8qSP71aMqFDkzSYBY8VH8/PH9AZWJSyeh9a37/Z4BEb6
	 BY5fmlyDQ5eFJQd2G3fIEBEM5mixQ3T+EGAdomvd6DxceKqj1xwjANf95BxEqdkEcIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798891057;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=k6QdmYwvHB5eSKt4WnynYutNbswPWtt63Zpu+yLtt38=;
	b=WIJ4hgacbWhDKo0sc9ccA464mooSD2sWQbggtTvozBoU0qJbjMmhvnX5YqJbxrysvhq3
	 dtvSMbcmx+zWzksbIhq2yalcI1oIugEH9tb51q6lugsbFJhgde2mFCL6Bo4de+M+FFvt/
	 CnHBw1QO4lWQ40xnVlIACaUxbg+F/1VeQ+8L4bB8wLMq2ExXJTQ6pIwceYKUTolTd4inR
	 uA8NkdKseI5CVhhuov4EI2kA3+43xCdaHPcYRu+ZqZlJrrHGcfnY664NdUIsb91EACKIF
	 +g/Zj/uZhOQ4tKx/CVxy8kyn6mACyfKa6VOclyJ4fgLCC0Un3R1xmViYKXCDttC/7tg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tw3WXjTD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEDB1606A698;
	Sat,  2 Jan 2027 11:57:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tw3WXjTD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798891057;
	b=cePIF3Q6Q/FxE42NXFcuzXmb/NrhIBIZFaJLgZNgi4Wi0GS2SwpVWDrXFj+ED7qFURJk
	 LO5jdiaVhchaMxlyCwnsB9otiELEqdOXwi0UbSuWPOdjgXSe8zwBeuI6A913weofLhN6z
	 2o/MyunkO/ZsW9/X55kwvBRw1s9VN42DhnTmbBE9iiTFCNRZYHLLxBqpDFLhSqCFM7CPj
	 d6GmecQPcfCbw3VrttoLTWWqyIE8JEi46RHl1nV1zKWSnmMs+jXbWloGFtUfBYXExywxT
	 zapF62HULL8ZH75nqk34E6aSSFxyE7hJSFmLwLLFQlS2iboSX4H+zQ8rWDQwkK9xiDg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798891057;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=k6QdmYwvHB5eSKt4WnynYutNbswPWtt63Zpu+yLtt38=;
	b=Yxl0LAk1oBhA7i5jxUKEFs3ezk32vbb1/l9L+fpi7UryPe+9Oj3vy60t5jET2bx7llXM
	 5AYnLYW1q3GQrSCriU4dYsduqEZE9dERSO55nMR5d0eX3dmG02zdYD6w13pXb02uAvfGY
	 GSI3vYpa/feK7wyRTn6yqd/L6mrMcQXY5b73ttwseb7vk8F+x7Z4xG0sLJr+JQfXTIPOi
	 eEXwYZbypjBSsRthaJHPW1+KV6uxWVzqDanOUkX0BeSyyZDpE0a6KCXvK4ezwIGpqswTh
	 sn+q01SWztZQIjoJAxs+f5fDmRlmmf4rL0EnsXwo5xTNS25yvqx5rfiMmRsrF3Zws6Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 040011F000D3;
	Sat,  2 Jan 2027 11:57:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798891057;
	bh=k6QdmYwvHB5eSKt4WnynYutNbswPWtt63Zpu+yLtt38=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Tw3WXjTDGLXTXnHKnMd8geBz6ll87kKDJPu6ahANEOkesjShOTgu183f1s0JhvQo7
	 FaZY+jSNjzzJsHfAtsAFhzHqeA/aMpmRUQCfGdU5y1WGrLFq/sdShCmcbr4I4/uEUX
	 aPnZSzRtCsrTOIgi2OddGFpDxIor9ChIC+0AP6ICYs37iZa6VxJglxKC3YGB4+n2xf
	 l8FDqy4XShZpSyT5wU7qi5u5M1wmebiPv+KBZC9cUzfk7bDGcdZzCjzlSwHUI9OLJ5
	 PWzVgQMyAx2R2krgwF1gW8wB5OJFGW+XjsYvPJAgDyyoPC7CMkkHlYqfg/bt7eooJM
	 LUboMoNsYKL2A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 811C959547;
	Sat,  2 Jan 2027 11:57:36 +0000 (UTC)
From: Fedor Truntsev via B4 Relay <devnull+ftruncev.gmail.com@kernel.org>
Date: Sat, 02 Jan 2027 05:57:37 -0600
Subject: [PATCH] io_uring: remove stale cacheline alignment from struct
 io_hash_bucket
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
Message-Id: <20270102-io-uring-hash-bucket-unalign-v1-1-9b25f9a53f54@gmail.com>
X-B4-Tracking: v=1; b=H4sIADDmOGsC/x3MwQqEIBCA4VeJOe+ACpXsq0QHs0mHlil0jSB69
 6TLD9/lvyBTYsrwbS5IdHDmTSr0pwEfnQRCnqvBKNMrrQzyhiWxBIwuR5yKX+mPRdyPg6C1vrd
 drW4J6mJPtPD57ofxvh9gBg3YbgAAAA==
To: axboe@kernel.dk
Cc: io-uring@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Fedor Truntsev <ftruncev@gmail.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798891056; l=1909;
 i=ftruncev@gmail.com; s=20270101; h=from:subject:message-id;
 bh=DL6McUPwhdYLNGWysd+A4bLWKa1vZpHz7bJs57s0szg=;
 b=xt8ZVfst5bcukk7y/8YIyeEBJDHZPVNEca0t13k/QqsaZdbc/KeXctTIbRNrCYL7ICkVcDqJ3
 bdNOxbNajAYCckxWa9FTcXJhM0VCVew09pgDFZXNMQZHgl0HDzd3jY9
X-Developer-Key: i=ftruncev@gmail.com; a=ed25519;
 pk=gOiF6ZDBg7UvEnd2gP8u7/MWbBAQrRWPdd7GOrA51t4=
X-Endpoint-Received: by B4 Relay for ftruncev@gmail.com/20270101 with
 auth_id=2089
X-Original-From: Fedor Truntsev <ftruncev@gmail.com>
Reply-To: ftruncev@gmail.com
Content-Transfer-Encoding: 7bit

From: Fedor Truntsev <ftruncev@gmail.com>

struct io_hash_bucket contains only a single struct hlist_head pointer
(8 bytes on 64-bit) and is used exclusively for ctx->cancel_table,
whose accesses are serialized under ctx->uring_lock rather than
per-bucket locks.

The leftover ____cacheline_aligned_in_smp annotation pads each 8-byte
bucket to a full cacheline (64 bytes on x86_64, 128 bytes on 128-byte
cacheline architectures), inflating a 256-bucket cancel_table from
2 KiB to 16 KiB (or 32 KiB) and multiplying cacheline touches by 8x-16x
during full-table scans (io_poll_file_find(), io_poll_cancel_all(),
io_poll_remove_all(), and fdinfo).

Drop ____cacheline_aligned_in_smp from struct io_hash_bucket so 8
buckets pack per 64-byte cacheline (verified with pahole: size 64 -> 8
bytes on x86_64).

Tested on Linux 7.4.0 x86_64 KVM (AMD Ryzen 9 7950X, 16 vCPU,
CONFIG_PROVE_LOCKING=y, 0 warnings) with cq_entries=8192 (256 buckets,
16 KiB -> 2 KiB) running 99,968 IORING_ASYNC_CANCEL_FD lookups across 3
interleaved pairs:

  Before (median): 222.48 ms (2225.5 ns/op)
  After  (median): 200.05 ms (2001.1 ns/op, -10.1%)

Compiled with W=1 (0 warnings) for both CONFIG_IO_URING=y and
CONFIG_IO_URING=n.

Signed-off-by: Fedor Truntsev <ftruncev@gmail.com>
---
 include/linux/io_uring_types.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/io_uring_types.h b/include/linux/io_uring_types.h
index 8111b8ea9..5c155c9df 100644
--- a/include/linux/io_uring_types.h
+++ b/include/linux/io_uring_types.h
@@ -102,7 +102,7 @@ struct io_file_table {
 
 struct io_hash_bucket {
 	struct hlist_head	list;
-} ____cacheline_aligned_in_smp;
+};
 
 struct io_hash_table {
 	struct io_hash_bucket	*hbs;

---
base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
change-id: 20270102-io-uring-hash-bucket-unalign-88c78688c15e

Best regards,
-- 
Fedor Truntsev <ftruncev@gmail.com>


