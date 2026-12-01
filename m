Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124121;
	b=fnJhraSBINx0yidqEKuejy8gnSBxiwpy06JB/QuBfUr2Uzwrik+haQcR4wj4pCQAbwUH
	 05cOjmQ/BXeO6U1spZLirStZ2SOvsKEFiaeDsri1O8UE57aHB0sUg5T8c8Zr64k1VebLR
	 Whu6+Px/cI8fYOx2z1rfODfy62pxsXiEEPICaBC+ceSUfjJ9hp4Can3+iRuaccFg6aNgZ
	 bcL3vTEXoAEY4+opcZM8jdlszDG7b7EesGEPdT57SM8jDuy/NrEpcjye8jHnFdJ74OZO7
	 Y1cnn1C7S21wszArgAkiniXD92SddHcAAQBnqV++As15qYCNjeh6BnMPmAXrTJzM2jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124121;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Sqw1OEcDnLlURp3kmQ3wpZdV2ihuvHvM2lPJi++T1LY=;
	b=adgMbEKN7HyUHu0oU2hg8dbA6E/1//Z7d0qvPiQTImlhM3UvjbjVSD3IFiS23AUvhD/8
	 O6CNJPmexkst/sudpPpPS4GTWjDsn4qktc6K4jaHhB9XOUurCw+uChtwI/HfYNfEpiVkY
	 aOooBT2eGTn8Xi8SoQBQOWz0FmZQzdcyKR2HXv1fskhZmuH7MoEd/mDK9POSToLrTKi7t
	 45WeZIfQKMoIu5nyoKUakq2N2ZlFWNfwQtfwaEYWkLMX9SbRXIBAjXW4m+JKhc76axXPP
	 AJtKvFq0cigKfW1cMo/Q/c0B2SDhPXqWCcSF9cs27ulYZ4cEqyepWPQpP8+StzxTDBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lists.scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=EMjKmkvK;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEF69606A32A
	for <io-uring@vger.kernel.org>; Tue,  1 Dec 2026 11:22:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEF69606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lists.scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.scylladb.com header.i=@lists.scylladb.com header.a=rsa-sha256 header.s=google header.b=EMjKmkvK
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so86160195e9.3
        for <io-uring@vger.kernel.org>; Tue, 01 Dec 2026 03:22:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=lists.scylladb.com; s=google; t=1796124119; x=1796728919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sqw1OEcDnLlURp3kmQ3wpZdV2ihuvHvM2lPJi++T1LY=;
        b=EMjKmkvKe99raccnpJwARuYg64IpYq172xuH/g0iX2eZKQbJGnHQRNz3m6K+vfVKDg
         rH/TB0mc0s02RgtmZDHTBcnASLx/N5j9D8HYF3mrM2AlUOjh1WOCbhe2K8WzyBjdZhSI
         v3QMUZbhbpGRd42gh2LkFG1nSuf9JTatlyqDGksG9gXE71Ayilme0VGIJjuN8aZhEmaG
         lD5FGbaTsUO8pTS+KSoA5/kBRM9AmCkJHZoG4nmtYdmpjV0Jo9cf8d0Bg5/GGkULBoi5
         S2OVfoSXXipkv5FJkJRqsavyoYVO/rdO1bg6aWKTK8b47qtG4+f0bmPQq4RcFxtS7uVz
         3Cxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124119; x=1796728919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sqw1OEcDnLlURp3kmQ3wpZdV2ihuvHvM2lPJi++T1LY=;
        b=QJaj6LELWDX/p+9MhoJx1R60A4oYslndu4A/Lo+X5tmi3SlOCvQkgWQV4QKvimCMoV
         qg2ZABjrZULGxpIERuNxwnUFSVe8HdAmImEXUNvm0Y02yCu/orDWn9FICNDMIjk75IC6
         3STT2/E5ckrom8FUanux4Rj2jP3we2oM3gWxpBhsI1/3E5YbrQaU8w9UbHgbn+e6lk/0
         /67Nk0+/IvFvWLCieHOPeea2STfCzdXwQ1d7cleaKWo7LZrCmZkKlPZB1EzSF2jeXe24
         vHnsLrQ7RMwVIvFkrZM8PcoqUWbH9zD8A9PTGDHaT1rczpd1z2RIxdnBAjRyiXxq2DMj
         u01Q==
X-Forwarded-Encrypted: i=1; AL+hErG2yqGA70D2UzqVFyZ6FF8Nsln6NUzxhbYN4xC5bW6SLF+YLofvIgh46jagMwPgU+Jd6YJJWDlu2g==@vger.kernel.org
X-Gm-Message-State: APuU4Z97qkL9/fvRi8qjv/Gqnor/5VvJWVSMqIXxQh6Id1mWVPYSYSw+
	kJee/Na920PUZCZACoIkXe0gMGoxWOKCiHGqOf/+doP8/FpOOLXbwENcysO9z0IIHD4=
X-Gm-Gg: AZFdTZf1o86tJkChgTdfYVnHh1Ya2i640l/yHfV5yCodgg8NxZBvgkyg8L6aX0jYnRS
	7ka2riJeNN2bqnvMbcYqUmiRafuBnj4aGa24rUtSfRvMhXGumNXPr+Xe7LdnxrjXgVmhyPHFK5n
	oAhN45LFEWlpw91+GU9uv+2jUzWiEneKF51zepBMq2FC4FRUOukovFbpGmvjKiSCt7PbN/66hPT
	WSoKwzsbEN8OojXtk35iOgmXD5qhafwHDh15hnZ0oOs1b3uemtyfyLq5s12KaE+CvIhgkxDRwKC
	VixO6/CvtvxrTyQqzRFjkAQleoVTbgZduIyRgEIIePp4NHzJsOsJEBXdhGO6rlk9qqpRordgLKh
	k7x7f0TaiGh4ZfUvPnZfYEmKESXdP6flhysZLaUcZCrCrsvzWS9weeLeFHK1kq7+9b2RzCZXMFN
	Hwtv/yFMxV3Qip/eW7WkEf3WWFuoMpybKs5vPSQfMvwsQvlWjdiagrVomVPUGJYDcoT0gzBomSe
	swQtpqZ+CHbJZpGb8jmJ0zMUP5tsBEaIhUgOmHkLCO3ZbIwXhYjNIc4Fu/i0CDAS7fkgXq2X2Sf
	bBZf3yEPv7CsEsV1eFlWhsYfr2ELPB63gJZdiUZo5xxj2sYe6/7NZJFnzQ==
X-Received: by 2002:a05:600c:3ba3:b0:4bb:6118:4c9a with SMTP id 5b1f17b1804b1-4bb88819940mr854267815e9.30.1796124119219;
        Tue, 01 Dec 2026 03:21:59 -0800 (PST)
Received: from avi.scylladb.com ([2a09:bac6:3ac2:1137::1b7:18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110c3csm67625054f8f.36.2026.12.01.03.21.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:21:58 -0800 (PST)
From: Avi Kivity <avi@lists.scylladb.com>
To: linux-nfs@vger.kernel.org,
	io-uring@vger.kernel.org
Cc: Avi Kivity <avi@scylladb.com>,
	kernel test robot <lkp@intel.com>
Subject: [PATCH v2 2/6] task_work: export task_work_add() to the NFS client
Date: Tue,  1 Dec 2026 12:37:15 +0200
Message-ID: <20261201103843.2855815-3-avi@lists.scylladb.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201103843.2855815-1-avi@lists.scylladb.com>
References: <20261201103843.2855815-1-avi@lists.scylladb.com>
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

From: Avi Kivity <avi@scylladb.com>

The NFS client is about to complete O_DIRECT writes issued from io_uring
by queueing the remaining COMMIT/resend work onto the submitting task
with task_work_add(), instead of bouncing it through the nfsiod
workqueue.  NFS is usually built as a module, so it needs the symbol
exported.

Export it only to the nfs module rather than to all GPL modules, as
task_work is a fairly low-level facility and there are no other modular
users.

Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261201162835.FD9ZTWyI-lkp@intel.com/
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Avi Kivity <avi@scylladb.com>
---
 kernel/task_work.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/task_work.c b/kernel/task_work.c
index 0f7519f8e7c93..3c7bf33420fbf 100644
--- a/kernel/task_work.c
+++ b/kernel/task_work.c
@@ -1,6 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0
+#include <linux/export.h>
 #include <linux/irq_work.h>
 #include <linux/spinlock.h>
 #include <linux/task_work.h>
 #include <linux/resume_user_mode.h>
 
@@ -100,10 +101,11 @@ int task_work_add(struct task_struct *task, struct callback_head *work,
 		break;
 	}
 
 	return 0;
 }
+EXPORT_SYMBOL_FOR_MODULES(task_work_add, "nfs");
 
 /**
  * task_work_cancel_match - cancel a pending work added by task_work_add()
  * @task: the task which should execute the work
  * @match: match function to call
-- 
2.56.1

