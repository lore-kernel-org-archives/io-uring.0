Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425836;
	b=2lYdrFsKOjDZPqlOA/6+cQS6CBl82g8Aawf8viAejor3dIs7WcwtQ4P4K+CJZHc62MjY
	 D71VhimUyPR3iwDkud601UUWYPQghwWJSjAFqoutXplXEfK0QPAEeRW40MbrXQUwELq3g
	 P/Ogb4P6HFJF5v1VQu6xblJtUM10Om95vHyBUfarGZO9qKVr7mFWr6UNP3v5I45vmvw6T
	 HrYjMqOXLis+sPGbH1IxwB3burmns+/U0UCmeYNSivG3v1/jNZHpjst0kDZEKgdng4hFQ
	 nZ5Mm0uDxhZlukfW8H0AIi3kEgnDz3sonINoQvpXor5MNurVVZ12LmmRG03Hwt3mQ8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425836;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=v+fPT2ISJzs3hx4SGuo2HK2sUhcDgfHMeJf3isBf2MU=;
	b=AF73p7ZfctlFnW8m2giToGWd6rmTOzM8u7xG3sfMdPMrTMCPnfZ0HT1R0W0SciqJnV7Q
	 D5Cc+PR4XS47K7+c5vvtVSO1G05nwbLUD0bidQ1vEVpPKf96FTinACq5wsEjFSCfrG57U
	 Zyw1ZEk0ZssE7R2f7XzElyeAJXVYtVe3d7BPRPncZ/+xH+ahONXVU39pD9TvsOhGrkjWr
	 LwLVBQ/gqHe1MO1ckqKUEmtz/Fup1YPHL+vTZQ/1taWmK5YovNvt+WB/CCui2kz3YzVus
	 WFRtrhe2MNY0QjknUJsi/VS3UvNi2qdwBHraRrACfoe7ZkP2d8cmmSOJDCyUpTMWvXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--almasrymina.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h8dWOgcy;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 590B1606A688
	for <io-uring@vger.kernel.org>; Fri,  4 Dec 2026 23:10:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 590B1606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--almasrymina.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=h8dWOgcy
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3875029077eso4515706eec.0
        for <io-uring@vger.kernel.org>; Fri, 04 Dec 2026 15:10:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796425835; x=1797030635; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v+fPT2ISJzs3hx4SGuo2HK2sUhcDgfHMeJf3isBf2MU=;
        b=h8dWOgcyqrXRVdFxRBcDLIK+4X71SqJdRg6rjuJ1BMmD2tDKh9QsG6IscMWoY70euk
         Z/qziprU2aPo4vug3MR7FGUcg/ggB8MLkJqmvcPDUmbtLSq8d3IKFUS6sT07x3u2QSsT
         ECGrcEqP9EOaeRTjZjAleXgz8hy2P69nW4hyA3R1m9Cv0AauNGsZ7Qrm7CbM/iqpeHyv
         LIO9812hV6sRaYIzWxtaM48fpHf89Memc2eGOvgOYtuSw9HW3n2OB4cMIEeZxFZEAnFK
         4TWfKg+zx9wCMec3w09bukPo+B5BvzXUtUFwFC0M/UZMfxTy76lFdmdGD/lOe94F6uts
         Jmbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796425835; x=1797030635;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v+fPT2ISJzs3hx4SGuo2HK2sUhcDgfHMeJf3isBf2MU=;
        b=bQkvmLz5nkH/o7NZI8pUL5G5nQqYDNyWH/8WLoEDfTB6fpWPsShFa3YXm7GGXzSZ1k
         vHrKWPbgewdN6w+mihd3acFxGzt5769cMyQ5ycneJ7VFEVJfZrtTBvQwCswLt6UrrtV2
         37N+EUZuR4fhF8KNo9XnUpjMdCEjyv9CDriAIFetD0bNwUUuaADnCdnvAxC1uTmgqHgn
         OBtFEQK2+3/lCFsi6iovVVJEU2XkSvD7Ob4CKqUjYmghiY3i62X7kM/h0mGyaiDiqf5i
         6ZkxhyaQriZ7jx5hhhxYoqpXAcO9hw1xOdMvWnXrT2v1yCtXXGlY42miDy0coUYc2gK1
         weyw==
X-Forwarded-Encrypted: i=1; AL+hErEcBn2Fv2YsHD53slXlDBkS4Vkh3kX0JgNdPM3/Nq0xjWpZQhK4QAkT5SsdByNqqC0yj/E0nFoH7Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uFXvumPiyNYFuHKid3faVyDVE9d3QDQ8PizfMiC3pMzMe1/D9Zv
	639JlyRcXVWfN4BWbfHDyAqpxqAn6VYy4jNk999eKdju4HhikQw9XhpngN9Uz7FGSxxo7HnfjTs
	PVI33z6oR96E+XTO6npagdnxHzg==
X-Received: from dychz24.prod.google.com ([2002:a05:7301:8618:b0:36e:f67b:23ab])
 (user=almasrymina job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:693c:394a:b0:387:42b9:913e with SMTP id 5a478bee46e88-38752173a35mr4192900eec.31.1796425835117;
 Fri, 04 Dec 2026 15:10:35 -0800 (PST)
Date: Fri,  4 Dec 2026 23:10:28 +0000
In-Reply-To: <20261204231030.3815575-1-almasrymina@google.com>
X-Mailing-List: io-uring@vger.kernel.org
List-Id: <io-uring.vger.kernel.org>
List-Post: <mailto:io-uring@vger.kernel.org>
List-Help: <mailto:io-uring+help@vger.kernel.org>
List-Subscribe: <mailto:io-uring+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:io-uring+unsubscribe@vger.kernel.org>
List-Owner: <mailto:io-uring+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204231030.3815575-1-almasrymina@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261204231030.3815575-5-almasrymina@google.com>
Subject: [PATCH net-next v5 4/6] net: devmem: synchronize and unmap all device
 bindings on unregister
From: Mina Almasry <almasrymina@google.com>
To: netdev@vger.kernel.org
Cc: Mina Almasry <almasrymina@google.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	linux-kselftest@vger.kernel.org, Stanislav Fomichev <sdf.kernel@gmail.com>, 
	Bobby Eshleman <bobbyeshleman@meta.com>, Nikolay Aleksandrov <razor@blackwall.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, David Wei <dw@davidwei.uk>, 
	Pavel Begunkov <asml.silence@gmail.com>, Jens Axboe <axboe@kernel.dk>, 
	Weiming Shi <bestswngs@gmail.com>, io-uring@vger.kernel.org, 
	Jesper Dangaard Brouer <hawk@kernel.org>, Ilias Apalodimas <ilias.apalodimas@linaro.org>
Content-Type: text/plain; charset="UTF-8"

net_devmem_dev_unregister() currently has three issues when tearing down
devmem bindings:

1. For TX bindings, it clears NET_DEVMEM_BINDING_LIVE and immediately
   calls net_devmem_dmabuf_binding_unmap() without waiting for an RCU
   grace period, racing with in-flight net_devmem_get_binding() lookups
   (both direct on dev and leased via binding->vdev).
2. For RX bindings, it skips bindings that still have
   NET_DEVMEM_BINDING_LIVE set. If an RX queue fails to close while
   userspace still holds the netlink socket open and defers unmapping,
   net_devmem_dev_unregister() would skip it too, leaving the dmabuf
   mapped past physical device unregistration.
3. It checks !netif_is_queue_leasee(dev), which is now obsolete since
   binding->dev always points to the physical device for both RX and TX
   bindings.

Split net_devmem_dev_unregister() into two passes separated by a single
synchronize_net():

- First pass clears binding->vdev for any binding referencing dev (both
  when unregistering a virtual device and when unregistering the
  physical device) and clears NET_DEVMEM_BINDING_LIVE for all bindings
  with binding->dev == dev.
- If any bindings match binding->dev == dev, call synchronize_net() once
  to wait for in-flight net_devmem_get_binding() RCU readers to finish.
- Second pass unmaps every binding with binding->dev == dev (both TX and
  any deferred-unmap RX bindings, regardless of whether LIVE was set)
  and clears binding->dev to NULL.

These issues were identified by code inspection while extending devmem
unregister teardown to leased queues; they have not been observed in
production or tested on real hardware. Verified with netdevsim and
netkit selftests in nl_netdev.py and nk_qlease.py.

Signed-off-by: Mina Almasry <almasrymina@google.com>
---
v4 -> v5:
- Split out net_devmem_dev_unregister() cleanup into its own patch.
- Add single synchronize_net() between clearing NET_DEVMEM_BINDING_LIVE
  and unmapping to close the TX net_devmem_get_binding() race (Paolo).
- Unmap all remaining bindings with binding->dev == dev (including live
  deferred-unmap RX bindings) and drop the now-obsolete
  !netif_is_queue_leasee(dev) check.

---
 net/core/devmem.c | 36 ++++++++++++++++++++++--------------
 net/core/devmem.h |  5 ++---
 2 files changed, 24 insertions(+), 17 deletions(-)

diff --git a/net/core/devmem.c b/net/core/devmem.c
index 3a894ff06b32b..a395f100d2f33 100644
--- a/net/core/devmem.c
+++ b/net/core/devmem.c
@@ -246,6 +246,7 @@ void net_devmem_dev_unregister(struct net_device *dev)
 {
 	struct net_devmem_dmabuf_binding *binding;
 	unsigned long xa_idx;
+	bool unmap = false;
 
 	netdev_assert_locked(dev);
 
@@ -254,26 +255,33 @@ void net_devmem_dev_unregister(struct net_device *dev)
 
 	xa_lock(&net_devmem_dmabuf_bindings);
 	xa_for_each(&net_devmem_dmabuf_bindings, xa_idx, binding) {
-		if (binding->direction == DMA_FROM_DEVICE) {
-			if (READ_ONCE(binding->dev) != dev ||
-			    xa_get_mark(&net_devmem_dmabuf_bindings, xa_idx,
-					NET_DEVMEM_BINDING_LIVE))
-				continue;
-		} else {
-			if (READ_ONCE(binding->vdev) == dev)
-				WRITE_ONCE(binding->vdev, NULL);
-			if (READ_ONCE(binding->dev) != dev)
-				continue;
+		if (READ_ONCE(binding->vdev) == dev)
+			WRITE_ONCE(binding->vdev, NULL);
+		if (READ_ONCE(binding->dev) == dev) {
 			WRITE_ONCE(binding->vdev, NULL);
 			__xa_clear_mark(&net_devmem_dmabuf_bindings, xa_idx,
 					NET_DEVMEM_BINDING_LIVE);
+			unmap = true;
 		}
+	}
+	xa_unlock(&net_devmem_dmabuf_bindings);
+
+	if (!unmap)
+		return;
+
+	/* Ensure no tx net_devmem_get_binding() are in flight after the
+	 * mark is cleared.
+	 */
+	synchronize_net();
 
-		xa_unlock(&net_devmem_dmabuf_bindings);
-		if (!netif_is_queue_leasee(dev))
+	xa_lock(&net_devmem_dmabuf_bindings);
+	xa_for_each(&net_devmem_dmabuf_bindings, xa_idx, binding) {
+		if (READ_ONCE(binding->dev) == dev) {
+			xa_unlock(&net_devmem_dmabuf_bindings);
 			net_devmem_dmabuf_binding_unmap(binding);
-		xa_lock(&net_devmem_dmabuf_bindings);
-		WRITE_ONCE(binding->dev, NULL);
+			xa_lock(&net_devmem_dmabuf_bindings);
+			WRITE_ONCE(binding->dev, NULL);
+		}
 	}
 	xa_unlock(&net_devmem_dmabuf_bindings);
 }
diff --git a/net/core/devmem.h b/net/core/devmem.h
index d3a5a482d99bf..4036aab286c4d 100644
--- a/net/core/devmem.h
+++ b/net/core/devmem.h
@@ -44,9 +44,8 @@ struct net_devmem_dmabuf_binding {
 	 * The binding undos itself and unmaps the underlying dmabuf once all
 	 * those refs are dropped and the binding is no longer desired or in
 	 * use. RX bindings are unmapped earlier when their queues are closed or
-	 * uninstalled, unless a leased or busy queue may still use the binding.
-	 * TX bindings are also unmapped earlier if their device is
-	 * unregistered.
+	 * uninstalled, unless a busy queue may still use the binding. Bindings
+	 * are also unmapped earlier if their device is unregistered.
 	 *
 	 * net_devmem_net_iov_inc_ref() on dmabuf net_iovs will increment this
 	 * reference, making sure that the binding remains alive until all the
-- 
2.56.1.915.g69d5ec7298-goog

